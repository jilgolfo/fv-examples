import frozen_notes_refund.proofs.satisfiability.Relation
import shared_proof_support.RefundHashes

namespace frozen_notes_refund.properties
open Acir AcirLib AcirLib.Shape AcirLib.Gadgets Oxide.RefundHashes frozen_notes_refund.transpile_acir_lean frozen_notes_refund.proofs.satisfiability
local instance : NeZero Acir.p := ⟨by decide⟩

set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- The path selector reconstructs the original header block number from exactly 30 binary limbs.
The bound therefore holds for the original ABI value on every accepted trace. -/
theorem archive_index (σ : Assignment) (h : Cert.program.accepts .upper σ) :
    (σ (ABI.frozen_tip.first + 14)).val < 2 ^ 30 ∧
    (σ (ABI.frozen_tip.first + 14)).val = fromLimbs 1 (lanes σ [2491, 2492, 2493, 2494, 2495, 2496, 2497, 2498, 2499, 2500, 2501, 2502, 2503, 2504, 2505, 2506, 2507, 2508, 2509, 2510, 2511, 2512, 2513, 2514, 2515, 2516, 2517, 2518, 2519, 2520]) ∧
    ∀ w ∈ [2491, 2492, 2493, 2494, 2495, 2496, 2497, 2498, 2499, 2500, 2501, 2502, 2503, 2504, 2505, 2506, 2507, 2508, 2509, 2510, 2511, 2512, 2513, 2514, 2515, 2516, 2517, 2518, 2519, 2520], (σ w).val < 2 := by
  have hr := selected (pp := Cert.parts) h [(2,143), (2,144), (2,145), (2,146), (2,147), (2,148), (2,149), (2,150), (2,151), (2,152), (2,153), (2,154), (2,155), (2,156), (2,157), (2,158), (2,159), (2,160), (2,161), (2,162), (2,163), (2,164), (2,165), (2,166), (2,167), (2,168), (2,169), (2,170), (2,171), (2,172), (2,173), (2,174)]
    (toRadix 9 1 22 [2491, 2492, 2493, 2494, 2495, 2496, 2497, 2498, 2499, 2500, 2501, 2502, 2503, 2504, 2505, 2506, 2507, 2508, 2509, 2510, 2511, 2512, 2513, 2514, 2515, 2516, 2517, 2518, 2519, 2520]) rfl
  obtain ⟨exactBits, boundedBits⟩ := toRadix_spec_exact (by decide) hr
  have bound := fromLimbs_lt 1 (lanes σ [2491, 2492, 2493, 2494, 2495, 2496, 2497, 2498, 2499, 2500, 2501, 2502, 2503, 2504, 2505, 2506, 2507, 2508, 2509, 2510, 2511, 2512, 2513, 2514, 2515, 2516, 2517, 2518, 2519, 2520]) (by
    intro b hb
    obtain ⟨w, hw, rfl⟩ := List.mem_map.mp hb
    exact boundedBits w hw)
  exact ⟨(by change (σ 22).val < 2 ^ 30; rw [exactBits]; exact bound), exactBits, boundedBits⟩

/-- The leaf at the first archive fold is the Poseidon2 sponge over all 23 original header fields. -/
theorem archive_header (σ : Assignment) (h : Cert.program.accepts .upper σ) :
    (σ 2487).val = headerHash (lanes σ [8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30]) := by
  have initial := perm_at (pp := Cert.parts) h 2 114 [2436, 8, 9, 2437] [2438, 2439, 2440, 2441] rfl
  change lanes σ [2438, 2439, 2440, 2441] = BlackBox.Poseidon2.permute [(σ 2436).val, _, _, (σ 2437).val] at initial
  rw [constant_at (pp := Cert.parts) h 2 112 2436 4195546849 (by decide) rfl, constant_at (pp := Cert.parts) h 2 113 2437 442721857769029238784 (by decide) rfl] at initial
  have step0 : lanes σ [2445, 2446, 2447, 2448] = absorb (lanes σ [10, 11, 12]) (lanes σ [2438, 2439, 2440, 2441]) := by
    have hp := perm_at (pp := Cert.parts) h 2 118 [2442, 2443, 2444, 2441] [2445, 2446, 2447, 2448] rfl
    change lanes σ [2445, 2446, 2447, 2448] = BlackBox.Poseidon2.permute [(σ 2442).val, (σ 2443).val, (σ 2444).val, (σ 2441).val] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 115 10 2438 2442 rfl] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 116 11 2439 2443 rfl] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 117 12 2440 2444 rfl] at hp
    exact hp
  have step1 : lanes σ [2452, 2453, 2454, 2455] = absorb (lanes σ [13, 14, 15]) (lanes σ [2445, 2446, 2447, 2448]) := by
    have hp := perm_at (pp := Cert.parts) h 2 122 [2449, 2450, 2451, 2448] [2452, 2453, 2454, 2455] rfl
    change lanes σ [2452, 2453, 2454, 2455] = BlackBox.Poseidon2.permute [(σ 2449).val, (σ 2450).val, (σ 2451).val, (σ 2448).val] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 119 13 2445 2449 rfl] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 120 14 2446 2450 rfl] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 121 15 2447 2451 rfl] at hp
    exact hp
  have step2 : lanes σ [2459, 2460, 2461, 2462] = absorb (lanes σ [16, 17, 18]) (lanes σ [2452, 2453, 2454, 2455]) := by
    have hp := perm_at (pp := Cert.parts) h 2 126 [2456, 2457, 2458, 2455] [2459, 2460, 2461, 2462] rfl
    change lanes σ [2459, 2460, 2461, 2462] = BlackBox.Poseidon2.permute [(σ 2456).val, (σ 2457).val, (σ 2458).val, (σ 2455).val] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 123 16 2452 2456 rfl] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 124 17 2453 2457 rfl] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 125 18 2454 2458 rfl] at hp
    exact hp
  have step3 : lanes σ [2466, 2467, 2468, 2469] = absorb (lanes σ [19, 20, 21]) (lanes σ [2459, 2460, 2461, 2462]) := by
    have hp := perm_at (pp := Cert.parts) h 2 130 [2463, 2464, 2465, 2462] [2466, 2467, 2468, 2469] rfl
    change lanes σ [2466, 2467, 2468, 2469] = BlackBox.Poseidon2.permute [(σ 2463).val, (σ 2464).val, (σ 2465).val, (σ 2462).val] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 127 19 2459 2463 rfl] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 128 20 2460 2464 rfl] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 129 21 2461 2465 rfl] at hp
    exact hp
  have step4 : lanes σ [2473, 2474, 2475, 2476] = absorb (lanes σ [22, 23, 24]) (lanes σ [2466, 2467, 2468, 2469]) := by
    have hp := perm_at (pp := Cert.parts) h 2 134 [2470, 2471, 2472, 2469] [2473, 2474, 2475, 2476] rfl
    change lanes σ [2473, 2474, 2475, 2476] = BlackBox.Poseidon2.permute [(σ 2470).val, (σ 2471).val, (σ 2472).val, (σ 2469).val] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 131 22 2466 2470 rfl] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 132 23 2467 2471 rfl] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 133 24 2468 2472 rfl] at hp
    exact hp
  have step5 : lanes σ [2480, 2481, 2482, 2483] = absorb (lanes σ [25, 26, 27]) (lanes σ [2473, 2474, 2475, 2476]) := by
    have hp := perm_at (pp := Cert.parts) h 2 138 [2477, 2478, 2479, 2476] [2480, 2481, 2482, 2483] rfl
    change lanes σ [2480, 2481, 2482, 2483] = BlackBox.Poseidon2.permute [(σ 2477).val, (σ 2478).val, (σ 2479).val, (σ 2476).val] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 135 25 2473 2477 rfl] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 136 26 2474 2478 rfl] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 137 27 2475 2479 rfl] at hp
    exact hp
  have step6 : lanes σ [2487, 2488, 2489, 2490] = absorb (lanes σ [28, 29, 30]) (lanes σ [2480, 2481, 2482, 2483]) := by
    have hp := perm_at (pp := Cert.parts) h 2 142 [2484, 2485, 2486, 2483] [2487, 2488, 2489, 2490] rfl
    change lanes σ [2487, 2488, 2489, 2490] = BlackBox.Poseidon2.permute [(σ 2484).val, (σ 2485).val, (σ 2486).val, (σ 2483).val] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 139 28 2480 2484 rfl] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 140 29 2481 2485 rfl] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 141 30 2482 2486 rfl] at hp
    exact hp
  have folded := step6
  rw [step5, step4, step3, step2, step1, step0, initial] at folded
  exact congrArg (fun st : List Nat => st.headD 0) folded

/-- On every accepted request, both archive roots open at the 30-bit position of the original header.
The first leaf is its serialized hash and the second is zero. Both openings use the same ABI siblings. -/
theorem frozen_tip_openings {x w} (hr : R .upper x w) :
    (w.getD 14 0).val < 2 ^ 30 ∧ ∃ bits : List Nat, bits.length = 30 ∧
    (∀ v ∈ bits, v < 2) ∧ (w.getD 14 0).val = fromLimbs 1 bits ∧
    Opening (headerHash ([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22].map (fun i => (w.getD i 0).val))) (bits.zip ([23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52].map (fun i => (w.getD i 0).val))) (x.getD 4 0).val ∧
    Opening 0 (bits.zip ([23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52].map (fun i => (w.getD i 0).val))) (w.getD 0 0).val := by
  obtain ⟨σ, h, rfl, rfl⟩ := hr
  obtain ⟨width, reconstruct, limbs⟩ := archive_index σ h
  refine ⟨width, lanes σ [2491, 2492, 2493, 2494, 2495, 2496, 2497, 2498, 2499, 2500, 2501, 2502, 2503, 2504, 2505, 2506, 2507, 2508, 2509, 2510, 2511, 2512, 2513, 2514, 2515, 2516, 2517, 2518, 2519, 2520], rfl, ?_, reconstruct, ?_, ?_⟩
  · intro v hv
    obtain ⟨b, hb, rfl⟩ := List.mem_map.mp hv
    exact limbs b hb
  · change Opening (headerHash (lanes σ [8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30])) ((lanes σ [2491, 2492, 2493, 2494, 2495, 2496, 2497, 2498, 2499, 2500, 2501, 2502, 2503, 2504, 2505, 2506, 2507, 2508, 2509, 2510, 2511, 2512, 2513, 2514, 2515, 2516, 2517, 2518, 2519, 2520]).zip (lanes σ [31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60])) (σ 4).val
    have finalRoot := congrArg Fin.val (eq_of_neg_add (x := 4) (y := 2699) (assertZero_at (PP := Cert.parts) h 3 127 rfl))
    rw [finalRoot, ← archive_header σ h]
    have tag := constant_at (pp := Cert.parts) h 2 175 2521 2982624097 (by decide) rfl
    have iv := constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl
    refine Opening.branch (swapParent (pp := Cert.parts) h [(2,176), (2,177), (2,178), (2,179)] 2491 2487 31 22340 22341 2522 2523 2 181 2521 2524 2525 2526 2527 2528 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 144 2491 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(2,182), (2,183), (2,184), (2,185)] 2492 2525 32 22342 22343 2529 2530 2 186 2521 2524 2531 2532 2533 2534 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 145 2492 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(2,187), (2,188), (2,189), (2,190)] 2493 2531 33 22344 22345 2535 2536 2 191 2521 2524 2537 2538 2539 2540 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 146 2493 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(2,192), (2,193), (2,194), (2,195)] 2494 2537 34 22346 22347 2541 2542 2 196 2521 2524 2543 2544 2545 2546 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 147 2494 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(2,197), (2,198), (2,199), (3,0)] 2495 2543 35 22348 22349 2547 2548 3 1 2521 2524 2549 2550 2551 2552 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 148 2495 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,2), (3,3), (3,4), (3,5)] 2496 2549 36 22350 22351 2553 2554 3 6 2521 2524 2555 2556 2557 2558 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 149 2496 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,7), (3,8), (3,9), (3,10)] 2497 2555 37 22352 22353 2559 2560 3 11 2521 2524 2561 2562 2563 2564 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 150 2497 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,12), (3,13), (3,14), (3,15)] 2498 2561 38 22354 22355 2565 2566 3 16 2521 2524 2567 2568 2569 2570 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 151 2498 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,17), (3,18), (3,19), (3,20)] 2499 2567 39 22356 22357 2571 2572 3 21 2521 2524 2573 2574 2575 2576 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 152 2499 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,22), (3,23), (3,24), (3,25)] 2500 2573 40 22358 22359 2577 2578 3 26 2521 2524 2579 2580 2581 2582 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 153 2500 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,27), (3,28), (3,29), (3,30)] 2501 2579 41 22360 22361 2583 2584 3 31 2521 2524 2585 2586 2587 2588 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 154 2501 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,32), (3,33), (3,34), (3,35)] 2502 2585 42 22362 22363 2589 2590 3 36 2521 2524 2591 2592 2593 2594 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 155 2502 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,37), (3,38), (3,39), (3,40)] 2503 2591 43 22364 22365 2595 2596 3 41 2521 2524 2597 2598 2599 2600 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 156 2503 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,42), (3,43), (3,44), (3,45)] 2504 2597 44 22366 22367 2601 2602 3 46 2521 2524 2603 2604 2605 2606 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 157 2504 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,47), (3,48), (3,49), (3,50)] 2505 2603 45 22368 22369 2607 2608 3 51 2521 2524 2609 2610 2611 2612 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 158 2505 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,52), (3,53), (3,54), (3,55)] 2506 2609 46 22370 22371 2613 2614 3 56 2521 2524 2615 2616 2617 2618 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 159 2506 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,57), (3,58), (3,59), (3,60)] 2507 2615 47 22372 22373 2619 2620 3 61 2521 2524 2621 2622 2623 2624 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 160 2507 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,62), (3,63), (3,64), (3,65)] 2508 2621 48 22374 22375 2625 2626 3 66 2521 2524 2627 2628 2629 2630 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 161 2508 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,67), (3,68), (3,69), (3,70)] 2509 2627 49 22376 22377 2631 2632 3 71 2521 2524 2633 2634 2635 2636 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 162 2509 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,72), (3,73), (3,74), (3,75)] 2510 2633 50 22378 22379 2637 2638 3 76 2521 2524 2639 2640 2641 2642 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 163 2510 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,77), (3,78), (3,79), (3,80)] 2511 2639 51 22380 22381 2643 2644 3 81 2521 2524 2645 2646 2647 2648 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 164 2511 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,82), (3,83), (3,84), (3,85)] 2512 2645 52 22382 22383 2649 2650 3 86 2521 2524 2651 2652 2653 2654 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 165 2512 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,87), (3,88), (3,89), (3,90)] 2513 2651 53 22384 22385 2655 2656 3 91 2521 2524 2657 2658 2659 2660 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 166 2513 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,92), (3,93), (3,94), (3,95)] 2514 2657 54 22386 22387 2661 2662 3 96 2521 2524 2663 2664 2665 2666 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 167 2514 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,97), (3,98), (3,99), (3,100)] 2515 2663 55 22388 22389 2667 2668 3 101 2521 2524 2669 2670 2671 2672 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 168 2515 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,102), (3,103), (3,104), (3,105)] 2516 2669 56 22390 22391 2673 2674 3 106 2521 2524 2675 2676 2677 2678 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 169 2516 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,107), (3,108), (3,109), (3,110)] 2517 2675 57 22392 22393 2679 2680 3 111 2521 2524 2681 2682 2683 2684 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 170 2517 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,112), (3,113), (3,114), (3,115)] 2518 2681 58 22394 22395 2685 2686 3 116 2521 2524 2687 2688 2689 2690 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 171 2518 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,117), (3,118), (3,119), (3,120)] 2519 2687 59 22396 22397 2691 2692 3 121 2521 2524 2693 2694 2695 2696 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 172 2519 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,122), (3,123), (3,124), (3,125)] 2520 2693 60 22398 22399 2697 2698 3 126 2521 2524 2699 2700 2701 2702 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 173 2520 1 rfl) rfl rfl) ?_
    exact Opening.root _
  · change Opening 0 ((lanes σ [2491, 2492, 2493, 2494, 2495, 2496, 2497, 2498, 2499, 2500, 2501, 2502, 2503, 2504, 2505, 2506, 2507, 2508, 2509, 2510, 2511, 2512, 2513, 2514, 2515, 2516, 2517, 2518, 2519, 2520]).zip (lanes σ [31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60])) (σ 8).val
    have finalRoot := congrArg Fin.val (eq_of_neg_add (x := 8) (y := 2879) (assertZero_at (PP := Cert.parts) h 4 47 rfl))
    rw [finalRoot]
    have tag := constant_at (pp := Cert.parts) h 2 175 2521 2982624097 (by decide) rfl
    have iv := constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl
    refine Opening.branch (zeroParent (pp := Cert.parts) h 2491 31 2703 2704 3 128 3 129 3 130 2521 2524 2705 2706 2707 2708 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 144 2491 1 rfl) rfl rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(2,182), (3,131), (3,132), (3,133)] 2492 2705 32 22342 22400 2709 2710 3 134 2521 2524 2711 2712 2713 2714 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 145 2492 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(2,187), (3,135), (3,136), (3,137)] 2493 2711 33 22344 22401 2715 2716 3 138 2521 2524 2717 2718 2719 2720 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 146 2493 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(2,192), (3,139), (3,140), (3,141)] 2494 2717 34 22346 22402 2721 2722 3 142 2521 2524 2723 2724 2725 2726 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 147 2494 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(2,197), (3,143), (3,144), (3,145)] 2495 2723 35 22348 22403 2727 2728 3 146 2521 2524 2729 2730 2731 2732 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 148 2495 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,2), (3,147), (3,148), (3,149)] 2496 2729 36 22350 22404 2733 2734 3 150 2521 2524 2735 2736 2737 2738 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 149 2496 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,7), (3,151), (3,152), (3,153)] 2497 2735 37 22352 22405 2739 2740 3 154 2521 2524 2741 2742 2743 2744 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 150 2497 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,12), (3,155), (3,156), (3,157)] 2498 2741 38 22354 22406 2745 2746 3 158 2521 2524 2747 2748 2749 2750 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 151 2498 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,17), (3,159), (3,160), (3,161)] 2499 2747 39 22356 22407 2751 2752 3 162 2521 2524 2753 2754 2755 2756 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 152 2499 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,22), (3,163), (3,164), (3,165)] 2500 2753 40 22358 22408 2757 2758 3 166 2521 2524 2759 2760 2761 2762 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 153 2500 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,27), (3,167), (3,168), (3,169)] 2501 2759 41 22360 22409 2763 2764 3 170 2521 2524 2765 2766 2767 2768 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 154 2501 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,32), (3,171), (3,172), (3,173)] 2502 2765 42 22362 22410 2769 2770 3 174 2521 2524 2771 2772 2773 2774 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 155 2502 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,37), (3,175), (3,176), (3,177)] 2503 2771 43 22364 22411 2775 2776 3 178 2521 2524 2777 2778 2779 2780 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 156 2503 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,42), (3,179), (3,180), (3,181)] 2504 2777 44 22366 22412 2781 2782 3 182 2521 2524 2783 2784 2785 2786 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 157 2504 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,47), (3,183), (3,184), (3,185)] 2505 2783 45 22368 22413 2787 2788 3 186 2521 2524 2789 2790 2791 2792 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 158 2505 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,52), (3,187), (3,188), (3,189)] 2506 2789 46 22370 22414 2793 2794 3 190 2521 2524 2795 2796 2797 2798 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 159 2506 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,57), (3,191), (3,192), (3,193)] 2507 2795 47 22372 22415 2799 2800 3 194 2521 2524 2801 2802 2803 2804 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 160 2507 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,62), (3,195), (3,196), (3,197)] 2508 2801 48 22374 22416 2805 2806 3 198 2521 2524 2807 2808 2809 2810 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 161 2508 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,67), (3,199), (4,0), (4,1)] 2509 2807 49 22376 22417 2811 2812 4 2 2521 2524 2813 2814 2815 2816 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 162 2509 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,72), (4,3), (4,4), (4,5)] 2510 2813 50 22378 22418 2817 2818 4 6 2521 2524 2819 2820 2821 2822 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 163 2510 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,77), (4,7), (4,8), (4,9)] 2511 2819 51 22380 22419 2823 2824 4 10 2521 2524 2825 2826 2827 2828 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 164 2511 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,82), (4,11), (4,12), (4,13)] 2512 2825 52 22382 22420 2829 2830 4 14 2521 2524 2831 2832 2833 2834 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 165 2512 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,87), (4,15), (4,16), (4,17)] 2513 2831 53 22384 22421 2835 2836 4 18 2521 2524 2837 2838 2839 2840 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 166 2513 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,92), (4,19), (4,20), (4,21)] 2514 2837 54 22386 22422 2841 2842 4 22 2521 2524 2843 2844 2845 2846 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 167 2514 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,97), (4,23), (4,24), (4,25)] 2515 2843 55 22388 22423 2847 2848 4 26 2521 2524 2849 2850 2851 2852 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 168 2515 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,102), (4,27), (4,28), (4,29)] 2516 2849 56 22390 22424 2853 2854 4 30 2521 2524 2855 2856 2857 2858 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 169 2516 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,107), (4,31), (4,32), (4,33)] 2517 2855 57 22392 22425 2859 2860 4 34 2521 2524 2861 2862 2863 2864 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 170 2517 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,112), (4,35), (4,36), (4,37)] 2518 2861 58 22394 22426 2865 2866 4 38 2521 2524 2867 2868 2869 2870 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 171 2518 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,117), (4,39), (4,40), (4,41)] 2519 2867 59 22396 22427 2871 2872 4 42 2521 2524 2873 2874 2875 2876 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 172 2519 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,122), (4,43), (4,44), (4,45)] 2520 2873 60 22398 22428 2877 2878 4 46 2521 2524 2879 2880 2881 2882 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 173 2520 1 rfl) rfl rfl) ?_
    exact Opening.root _

end frozen_notes_refund.properties
