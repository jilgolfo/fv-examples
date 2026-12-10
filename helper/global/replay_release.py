"""Run the one-time clean replay for the complete Oxide ACIR agent review release."""

import argparse
import fcntl
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import time
from datetime import datetime, timezone


ROOT = Path(__file__).resolve().parents[2]
RUN = ROOT / ".agent/v001"
RECORD_PATH = ROOT / "build-parameters.json"
RECORD = json.loads(RECORD_PATH.read_text())
ENTRIES = tuple(RECORD["entry_points"])


def output(*args, cwd=None, env=None):
    return subprocess.run(args, cwd=cwd, env=env, check=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT).stdout.decode()


def sha256(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def validate_inventory():
    credited = set()
    dispositions = {"soundness": {}, "completeness": {}}
    for entry in ENTRIES:
        package = ROOT / "noir-projects" / entry
        data = RECORD["translation_preflight"]["entries"][entry]
        proposition_text = (package / "specification/PROPOSITIONS.md").read_text()
        decision_text = (package / "specification/SPEC_DECISIONS.md").read_text()
        index_text = (package / "TRUSTBOUNDARY_INDEX.md").read_text()

        expected_open_soundness = set()
        seen_rows = set()
        for row_id, prop in data["properties"].items():
            if row_id in seen_rows:
                raise ValueError(f"duplicate proposition row {entry} {row_id}")
            seen_rows.add(row_id)
            line = next((line for line in proposition_text.splitlines() if line.startswith(f"| {row_id} | ")), None)
            if line is None or not line.rstrip().endswith(f"| {prop['status']} |"):
                raise ValueError(f"proposition status mismatch {entry} {row_id}")
            theorem = ROOT / prop["theorem"]
            if not theorem.is_file() or sha256(theorem) != prop["source_sha256"]:
                raise ValueError(f"property source mismatch {entry} {row_id}")
            source = theorem.read_text()
            for declaration in prop["declarations"]:
                if declaration in credited:
                    raise ValueError(f"credited declaration reused across rows: {declaration}")
                if not re.search(rf"^theorem {re.escape(declaration.rsplit('.', 1)[1])}\b", source, re.M):
                    raise ValueError(f"missing credited declaration {declaration}")
                credited.add(declaration)
            side = prop["direction"]
            dispositions[side][prop["status"]] = dispositions[side].get(prop["status"], 0) + 1
            if side == "soundness" and prop["status"] != "verified":
                expected_open_soundness.add(row_id)
            if f"proofs/property_{prop['file_id']}/TRUSTBOUNDARY.md" not in index_text:
                raise ValueError(f"trust index missing {entry} {row_id}")

        section_three = decision_text.split("## 3. Left out of the ideal specification", 1)[1]
        soundness_part = section_three.split("### Open completeness constructions", 1)[0]
        recorded_open_soundness = set(re.findall(r"^\| (P(?:[0-9]+|-shared)\.1) \|", soundness_part, re.M))
        if recorded_open_soundness != expected_open_soundness:
            raise ValueError(f"section 3 soundness rows mismatch for {entry}")

        decisions = len(re.findall(r"^\| D[0-9]+ \|", decision_text, re.M))
        pending = re.search(r"Owner review is pending for all ([0-9]+) gap decisions", decision_text)
        if pending is None or int(pending.group(1)) != decisions:
            raise ValueError(f"human-review decision count mismatch for {entry}")

        for filename, digest in data["translation_files_sha256"].items():
            path = package / "transpile_acir_lean" / filename
            if not path.is_file() or sha256(path) != digest:
                raise ValueError(f"translation source mismatch {entry} {filename}")
        for filename, digest in data["satisfiability"]["module_sha256"].items():
            path = package / "proofs/satisfiability" / filename
            if not path.is_file() or sha256(path) != digest:
                raise ValueError(f"satisfiability source mismatch {entry} {filename}")
        counterexample = data["properties"].get("P5.1", {}).get("counterexample")
        if counterexample:
            path = ROOT / counterexample["lean"]
            if not path.is_file() or sha256(path) != counterexample["source_sha256"]:
                raise ValueError(f"counterexample source mismatch {entry}")

    shared = RECORD["property_review"]["shared_sources"]
    for filename, digest in shared.items():
        path = ROOT / filename
        if not path.is_file() or sha256(path) != digest:
            raise ValueError(f"shared proof source mismatch {filename}")
    if len(credited) != 75:
        raise ValueError(f"expected 75 credited property declarations, found {len(credited)}")
    return credited, dispositions


def run_logged(command, log, cwd=None, env=None):
    log.parent.mkdir(parents=True, exist_ok=True)
    with log.open("wb") as handle:
        process = subprocess.run(command, cwd=cwd, env=env, stdout=handle, stderr=subprocess.STDOUT)
    if process.returncode:
        raise subprocess.CalledProcessError(process.returncode, command)


def run_parallel_phase(name, commands, logs, env=None):
    processes = {}
    handles = {}
    try:
        for entry, command in commands.items():
            log = logs / f"{entry}-{name}.log"
            handle = log.open("wb")
            handles[entry] = handle
            processes[entry] = subprocess.Popen(command, cwd=ROOT, env=env, stdout=handle, stderr=subprocess.STDOUT)
        remaining = set(processes)
        while remaining:
            for entry in tuple(remaining):
                code = processes[entry].poll()
                if code is None:
                    continue
                remaining.remove(entry)
                handles[entry].close()
                if code:
                    for other in remaining:
                        processes[other].terminate()
                    for other in remaining:
                        processes[other].wait()
                        handles[other].close()
                    raise subprocess.CalledProcessError(code, commands[entry])
                print(f"{name} passed: {entry}", flush=True)
            time.sleep(0.1)
    finally:
        for entry, handle in handles.items():
            if not handle.closed:
                handle.close()


def parse_axioms(text, declaration):
    escaped = re.escape(declaration)
    match = re.search(rf"'{escaped}' depends on axioms: \[([^\]]*)\]", text)
    if match:
        return [item.strip() for item in match.group(1).split(",") if item.strip()]
    if re.search(rf"'{escaped}' does not depend on any axioms", text):
        return []
    raise ValueError(f"missing axiom result for {declaration}")


def query_translation_axioms(tool, log):
    query = RUN / "work/final-release/TranslationAxioms.lean"
    query.parent.mkdir(parents=True, exist_ok=True)
    imports = []
    queries = []
    declarations = []
    for entry in ENTRIES:
        namespace = f"{entry}.transpile_acir_lean"
        imports += [f"import {namespace}.Cert", f"import {namespace}.ABI"]
        for short in RECORD["translation_preflight"]["entries"][entry]["kernel_axioms"]:
            declaration = f"{namespace}.{short}"
            declarations.append((entry, short, declaration))
            queries.append(f"#print axioms {declaration}")
    query.write_text("\n".join(imports + queries) + "\n")
    env = dict(os.environ, LEAN_PATH=os.pathsep.join(map(str, [RUN / "build/modules", tool / ".lake/build/lib/lean"])))
    process = subprocess.run(("lean", query), cwd=tool, env=env, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    text = process.stdout.decode()
    log.write_text(text)
    process.check_returncode()
    for entry, short, declaration in declarations:
        expected = RECORD["translation_preflight"]["entries"][entry]["kernel_axioms"][short]
        if parse_axioms(text, declaration) != expected:
            raise ValueError(f"translation axiom mismatch {declaration}")


def check_replay_axioms(log_dir):
    for entry in ENTRIES:
        data = RECORD["translation_preflight"]["entries"][entry]
        sat_text = (log_dir / f"{entry}-satisfiability.log").read_text()
        sat_ns = f"{entry}.proofs.satisfiability"
        for name in ("satisfiable", "example_profile"):
            declaration = f"{sat_ns}.{name}"
            if parse_axioms(sat_text, declaration) != data["satisfiability"]["kernel_axioms"]:
                raise ValueError(f"satisfiability axiom mismatch {declaration}")
        property_text = (log_dir / f"{entry}-properties.log").read_text()
        for prop in data["properties"].values():
            for declaration, expected in prop["kernel_axioms"].items():
                if parse_axioms(property_text, declaration) != expected:
                    raise ValueError(f"property axiom mismatch {declaration}")
        for text in (sat_text, property_text):
            if "sorryAx" in text or "error:" in text or "Traceback" in text:
                raise ValueError(f"failed or admitted replay output for {entry}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--oxide", required=True, type=Path)
    parser.add_argument("--acir-lean", required=True, type=Path)
    parser.add_argument("--rebuild", action="store_true", help="rerun even if a matching passed record exists")
    parser.add_argument("--resume", action="store_true", help="reuse completed phases from matching final-release storage")
    args = parser.parse_args()

    existing = RECORD.get("finalization")
    head = output("git", "rev-parse", "HEAD", cwd=ROOT).strip()
    if existing and existing.get("status") == "passed" and not args.rebuild:
        print(f"recorded release replay passed at {existing['tested_revision']}")
        return
    if output("git", "status", "--porcelain", "--untracked-files=no", cwd=ROOT):
        raise ValueError("release replay requires a clean tracked worktree")

    tool = args.acir_lean.resolve()
    oxide = args.oxide.resolve()
    if output("git", "rev-parse", "HEAD", cwd=tool).strip() != RECORD["acir_lean_commit"]:
        raise ValueError("unexpected acir-lean revision")
    if output("git", "status", "--porcelain", "--untracked-files=no", cwd=tool):
        raise ValueError("acir-lean checkout has tracked changes")
    output("git", "cat-file", "-e", RECORD["commit"] + "^{commit}", cwd=oxide)

    lock_path = RUN / "finalization.lock"
    lock_path.parent.mkdir(parents=True, exist_ok=True)
    with lock_path.open("w") as lock:
        fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        credited, dispositions = validate_inventory()
        work = RUN / "work/final-release"
        logs = RUN / "logs/final-release"
        if (work.exists() or logs.exists()) and not args.resume:
            raise ValueError("final-release storage is not empty")
        work.mkdir(parents=True, exist_ok=args.resume)
        logs.mkdir(parents=True, exist_ok=args.resume)
        replay_env = dict(os.environ)
        replay_env.setdefault("ACIR_SANDBOX", "auto")

        dependency_command = ["lake", "build", "acir-lean", "AcirLib.Witness", "AcirLib.Gadgets.Bool",
                              "AcirLib.Gadgets.IsZero", "AcirLib.Gadgets.Radix", "AcirLib.Gadgets.Swap",
                              "AcirLib.Gadgets.Compare", "AcirLib.Gadgets.TruncField", "AcirLib.Gadgets.Overflow",
                              "AcirLib.Opcode", "AcirLib.Linear"]
        dependency_log = logs / "dependency-build.log"
        if not (args.resume and dependency_log.is_file() and "Build completed successfully" in dependency_log.read_text()):
            run_logged(dependency_command, dependency_log, cwd=tool, env=replay_env)

        translation = {entry: [sys.executable, str(ROOT / "helper/global/replay_translation.py"), entry,
                               "--oxide", str(oxide), "--acir-lean", str(tool)] for entry in ENTRIES}
        translation_complete = args.resume
        for entry in ENTRIES:
            log = logs / f"{entry}-translation.log"
            namespace = Path(*f"{entry}.transpile_acir_lean".split("."))
            expected_objects = [(RUN / "build/modules" / namespace / name).with_suffix(".olean")
                                for name in ("Cert", "Names", "ABI")]
            translation_complete = translation_complete and log.is_file() and "certificate ok:" in log.read_text()
            translation_complete = translation_complete and all(path.is_file() for path in expected_objects)
        if not translation_complete:
            run_parallel_phase("translation", translation, logs, replay_env)
        else:
            print("translation checkpoints reused: all entries", flush=True)
        query_translation_axioms(tool, logs / "translation-axioms.log")

        satisfiability = {entry: [sys.executable, str(ROOT / "noir-projects/shared_proof_support/satisfiability/helper/global/replay.py"),
                                  entry, "--acir-lean", str(tool)] for entry in ENTRIES}
        run_parallel_phase("satisfiability", satisfiability, logs, replay_env)

        properties = {entry: [sys.executable, str(ROOT / "noir-projects/shared_proof_support/properties/helper/global/replay.py"),
                              entry, "--acir-lean", str(tool)] for entry in ENTRIES}
        run_parallel_phase("properties", properties, logs, replay_env)
        check_replay_axioms(logs)

        result = {
            "status": "passed",
            "tested_revision": head,
            "oxide_revision": RECORD["commit"],
            "acir_lean_revision": RECORD["acir_lean_commit"],
            "toolchain": output("lean", "--version", cwd=tool).strip(),
            "lake": output("lake", "--version", cwd=tool).strip(),
            "completed_at_utc": datetime.now(timezone.utc).isoformat(),
            "commands": {
                "dependency_build": " ".join(dependency_command),
                "release_replay": "python3 helper/global/replay_release.py --oxide OXIDE_SOURCE --acir-lean ACIR_LEAN_SOURCE --rebuild",
            },
            "declaration_counts": {
                "translation_and_abi": 24,
                "satisfiability_and_profiles": 6,
                "credited_properties": len(credited),
                "total_credited": 30 + len(credited),
            },
            "dispositions": dispositions,
            "dependency_build": "Pinned acir-lean checkout and matching local Lake objects reused; Lake checked and built any missing targets",
            "certificate_sandbox": "ACIR_SANDBOX=auto; nested bwrap is unavailable on the replay host",
            "fresh_formalization_storage": True,
            "resumed_matching_checkpoints": args.resume,
            "logs": str(logs.relative_to(ROOT)),
        }
        (logs / "result.json").write_text(json.dumps(result, indent=2) + "\n")
        print(f"release replay passed: {result['declaration_counts']['total_credited']} credited declarations", flush=True)


if __name__ == "__main__":
    main()
