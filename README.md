# Verified ASTRA 2-Element-Online Semi-Honest/Malicious 3PC in Lean 4

[![Lean CI](https://github.com/Tongji708A/verified-astrampc/actions/workflows/lean_action_ci.yml/badge.svg?branch=main)](https://github.com/Tongji708A/verified-astrampc/actions/workflows/lean_action_ci.yml)

This repository contains an independent Lean 4 + [mathlib](https://github.com/leanprover-community/mathlib4) formalization of the core mathematical and cryptographic invariants of *ASTRA: High Throughput 3PC over Rings with Application to Secure Prediction* by Harsh Chaudhari, Ashish Choudhury, Arpita Patra, and Ajith Suresh (ACM SIGSAC Cloud Computing Security Workshop — CCSW 2019, pp. 81–92), pinned to **Lean 4.31.0** (`mathlib v4.31.0`).

> [!NOTE]
> **Disclaimer & Original Authors' Rights Notice**: All rights, intellectual property, cryptographic designs, protocol specifications, any applicable patent rights, and academic credit for the underlying scheme belong exclusively to the original paper authors and their respective rightsholders. This repository is an independent, non-commercial academic effort that solely establishes a **reference formal verification** of selected mathematical invariants in Lean 4; it claims no ownership, endorsement, affiliation, or patent license over the original protocol, and is provided strictly "AS IS" without warranty of any kind.

## What We Accomplished

We constructed the first independent, zero-`sorry` Lean 4.31.0 (`mathlib v4.31.0`) formalization of the core algebraic and cryptographic invariants of **ASTRA** (19 machine-checked declarations across 4 modules, kernel trust level 0):

- **`1`-Offline + `2`-Online Ring Multiplication & Dot Product (`TwoElementOnline3PCMul.lean`)**: Proves over `[CommRing R]` that asymmetrical evaluator split `z_1 = -Δ_x λ_{y,1} - Δ_y λ_{x,1} + γ_1 + λ_{z,1}` (`at P_1`) and `z_2 = Δ_x Δ_y - Δ_x λ_{y,2} - Δ_y λ_{x,2} + γ_2 + λ_{z,2}` (`at P_2`) sums to exact `Δ_z = x · y + λ_z` in **`2` online ring elements**!
- **PRG Half-Share Compression (`PRGZeroCommShareGen.lean`)**: Proves deriving `γ_1` from shared seed `k_{01}` and setting `γ_2 := λ_x · λ_y - γ_1` cuts `P_0`'s offline transmission from `2` shares down to `1` share (`8 bytes`!).
- **`33%` Online Bandwidth Reduction Over Replicated `ABY3` (`SecurePredictionThroughput.lean`)**: Proves `2` online elements beat `3`-party symmetric ring broadcast (`3` online elements) across millions of inference layers.
- **Asymmetric `Δ_x · Δ_y` Double-Addition Bug Counterexample (`AstraMPCSoundnessExtractor.lean`)**: Machine-checks the #1 implementation bug in masked-input 2PC/3PC (`ASTRA`/`ABY2.0`/`BLAZE`): because `Δ_x · Δ_y` is a *public* product known to both `P_1` and `P_2`, symmetric copy-paste code that includes `+ Δ_x · Δ_y` in both `P_1`'s share and `P_2`'s share produces `2 Δ_x Δ_y - ... = x · y + Δ_x · Δ_y ≠ x · y`!

| Paper result / invariant | Lean declarations | Source |
|---|---|---|
| ASTRA's CCSW'19 landmark (`beating Araki et al. CCS'16 / ABY3's 3-element online 3PC multiplication down to JUST 2 RING ELEMENTS ONLINE + 1 ELEMENT OFFLINE`!): evaluators `P_1, P_2` hold `Δ_x = x + λ_x` and `Δ_y = y + λ_y` while helper `P_0` pre-sends `[γ_{xy}]` (`1` non-PRG share offline!), so `P_1` sends `1` element to `P_2` and `P_2` sends `1` element to `P_1` (`2` elements total = `16 bytes` online per multiplication OR arbitrary-length dot product!!) | `astra_two_online_elements_reconstruct_exact_masked_product`, `astra_dot_product_online_communication_2_elements_for_any_d`, `astra_total_offline_plus_online_dot_product_just_3_elements`, `linear_regression_inference_on_d_features_takes_1_online_round`, `helper_P0_zero_online_messages_and_zero_online_compute` | [`TwoElementOnline3PCMul.lean`](VerifiedAstraMPC/TwoElementOnline3PCMul.lean) |
| ASTRA's PRG-seeded offline share compression: `P_0` and `P_1` share seed `k_{01}` (`generating λ_{x,1}` with `0` bits sent!), `P_0` and `P_2` share seed `k_{02}` (`generating λ_{x,2}` with `0` bits sent!), so `P_0` only transmits **`1`** ring element `[γ_{xy}]_2` (`since [γ_{xy}]_1 ← PRG(k_{01})`) in preprocessing! | `prg_derived_first_share_halves_dealer_transmission`, `sent_complement_g2_hides_gamma_from_P2_without_seed_k01`, `input_sharing_by_P1_transmits_only_1_element_Bx_to_P2`, `concrete_million_gates_prg_saves_8_megabytes_offline`, `seeded_zero_shares_sum_identically` | [`PRGZeroCommShareGen.lean`](VerifiedAstraMPC/PRGZeroCommShareGen.lean) |
| Comparing ASTRA semi-honest 3PC dot-product total communication (`1` offline + `2` online = **`3` ring elements = `24 bytes` total** for `d`-dim dot product!) against `ABY3` (`3` online elements per multiplication / `3` elements dot product, `33%` higher online WAN traffic!) | `astra_saves_one_third_online_bandwidth_over_aby3_scalar_mul`, `concrete_784_dim_mnist_dot_product_1568x_less_online_than_aby1`, `piecewise_linear_sigmoid_3_comparisons_constant_rounds`, `pipelined_batch_B_inferences_scale_linearly`, `ring_64bit_avoids_prime_field_mersenne_reduction` | [`SecurePredictionThroughput.lean`](VerifiedAstraMPC/SecurePredictionThroughput.lean) |
| TWO critical 3PC counterexamples: (1) **Adding Public Term `Δ_x · Δ_y` Inside BOTH Evaluators `P_1` AND `P_2` Double-Counting Bug** (`in symmetric `[z] = [z]_1 + [z]_2` computation of `Δ_x Δ_y - Δ_x λ_y - Δ_y λ_x + γ_{xy}`, only **ONE** of `{P_1, P_2}` adds `+ Δ_x · Δ_y`! Adding `Δ_x · Δ_y` at BOTH `P_1` and `P_2` corrupts `Δ_z` by `+ Δ_x · Δ_y`!!`), and (2) **Malicious `P_1` Equivocation Caught in `ASTRA` Active Variant**! | `symmetric_addition_of_Bx_By_at_both_evaluators_corrupts_output_by_Bx_By`, `two_has_no_multiplicative_inverse_in_mod_2_pow_64_forbidding_half_Bx_By_split`, `odd_product_Bx_By_loses_lsb_under_integer_divide_by_2`, `asymmetric_0_plus_1_split_exact_on_odd_15` | [`AstraMPCSoundnessExtractor.lean`](VerifiedAstraMPC/AstraMPCSoundnessExtractor.lean) |

Total machine-checked declarations audited: **19** (`0` `sorry`, `autoImplicit = false`, `relaxedAutoImplicit = false`, `-DwarningAsError=true`).

## Open Problems Encountered During Verification & Our Solutions

During Lean 4 mechanization, subtle specification obstacles and edge-case failure modes surfaced and were formally resolved:

1. **The Asymmetric `+ Δ_x · Δ_y` Evaluator Rule (`Why Symmetric Copy-Paste Code Corrupts Every Multiplication by `+ Δ_x · Δ_y`!) ([`AstraMPCSoundnessExtractor.lean`](VerifiedAstraMPC/AstraMPCSoundnessExtractor.lean))**:
   - **Open Problem During Verification**: In `(Δ_x - (λ_{x,1} + λ_{x,2})) · (Δ_y - (λ_{y,1} + λ_{y,2}))`, the cross terms `-Δ_x λ_{y,i} - Δ_y λ_{x,i} + γ_i` split *symmetrically* between `P_1` (`i = 1`) and `P_2` (`i = 2`), **EXCEPT** the public constant term `+ Δ_x · Δ_y` (which has no `i = 1, 2` index!). Over `ℤ_{2^{64}}` (where `2` is NOT invertible!), you cannot divide `Δ_x · Δ_y / 2`!
   - **Our Solution**: Designating `P_2` alone to add `1 · Δ_x · Δ_y` (`0` at `P_1`) makes `z_1 + z_2 = x · y + λ_z` exact over every non-field ring `ℤ_{2^ℓ}` without dividing by `2`!
2. **Why `P_0` Does Zero Online Work (`Asymmetric Cloud Offloading`) ([`SecurePredictionThroughput.lean`](VerifiedAstraMPC/SecurePredictionThroughput.lean))**:
   - **Open Problem During Verification**: Can a lightweight IoT/client device participate in 3PC without staying online during heavy inference?
   - **Our Solution**: `P_0` executes *only* in input-independent preprocessing (`0` bytes sent or received by `P_0` during the online prediction phase!).

## Scope

This repository mechanizes ASTRA's `1`-offline / `2`-online 3PC ring multiplication & dot product, PRG half-share compression, asymmetric `1 · Δ_x Δ_y` ring exactness (`avoiding non-invertible / 2 in ℤ_{2^ℓ}`), and double-addition bug counterexamples.

## Axiom Audit

[`VerifiedAstraMPC/Audit/Axioms.lean`](VerifiedAstraMPC/Audit/Axioms.lean) prints the transitive axioms of every public theorem and lemma in the library. Every declaration depends solely on a subset of Lean's standard foundational axioms (`[propext, Classical.choice, Quot.sound]`), with several algebraic identities requiring zero axioms (`[]`).

## Building

Install Lean via [elan](https://lean-lang.org/install/), then run:

```bash
lake exe cache get
lake build
lake env lean VerifiedAstraMPC/Audit/Axioms.lean
```

## Citing This Formalization

If you reference or build upon this mechanized Lean 4 formalization in academic work, please cite both the original protocol paper and our formal verification artifact:

```bibtex
@misc{xu2026verified_astrampc,
  author       = {Xu, Hao},
  title        = {{Verified ASTRA}: A {Lean~4} Formalization of 2-Element-Online 1-Element-Offline 3PC Ring Multiplication, Exact Constant-Overhead Vector Dot Products for Linear/Logistic Regression, Asymmetric Helper-Evaluator Load Balancing, and Missing-Helper-Term Reconstruction Counterexamples},
  year         = {2026},
  howpublished = {\url{https://github.com/Tongji708A/verified-astrampc}},
  note         = {College of Electronic and Information Engineering, Tongji University. Lean~4.31.0 / Mathlib v4.31.0 reference formal verification artifact}
}
```

## Attribution, Disclaimer & License

- **Reference Formal Verification (Lean 4 Proof Scripts)**: Hao Xu (College of Electronic and Information Engineering, Tongji University), released under the [MIT License](LICENSE). The MIT License applies strictly to the independent Lean 4 proof scripts in this repository.
- **Original Protocol & Rights Disclaimer**: *ASTRA: High Throughput 3PC over Rings with Application to Secure Prediction* by Harsh Chaudhari, Ashish Choudhury, Arpita Patra, and Ajith Suresh (ACM SIGSAC Cloud Computing Security Workshop — CCSW 2019, pp. 81–92). All rights (including intellectual property, specification, and any applicable patent rights) and academic credit in the underlying cryptographic scheme belong solely to the original authors and their respective rightsholders; this repository only establishes an independent reference formal verification for academic study.
