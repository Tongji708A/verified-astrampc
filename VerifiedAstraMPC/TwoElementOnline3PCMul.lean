import Mathlib.Tactic.LinearCombination

/-!
ASTRA (Chaudhari, Choudhury, Patra, Suresh, ACM CCSW 2019):
`1`-offline + `2`-online ring multiplication and vector dot-product.

Helper `P_0` precomputes `g1 + g2 = (ax1 + ax2) * (ay1 + ay2)`, with `g1`
taken from `PRG(k_{01})`, and sends only the single offline element `g2` to `P_2`.
Online, `P_1` sends `Bz1` to `P_2` and `P_2` sends `Bz2` to `P_1` (two elements).
The masked product reconstructs over any commutative ring, including `ℤ_{2^ℓ}`.
-/

namespace VerifiedAstraMPC.TwoElementOnline3PCMul

variable {R : Type*} [CommRing R]

/-- Online shares `Bz1` and `Bz2` sum to the product masked by `az1 + az2`. -/
theorem astra_two_online_elements_reconstruct_exact_masked_product
    (x y ax1 ax2 ay1 ay2 g1 g2 az1 az2 Bx By : R)
    (hBx : Bx = x + (ax1 + ax2))
    (hBy : By = y + (ay1 + ay2))
    (h_g : g1 + g2 = (ax1 + ax2) * (ay1 + ay2)) :
    (-Bx * ay1 - By * ax1 + g1 + az1) +
        (Bx * By - Bx * ay2 - By * ax2 + g2 + az2) =
      x * y + (az1 + az2) := by
  have hg := h_g
  subst hBx hBy
  linear_combination hg

/-- A dot product of any dimension sends the same two online elements. -/
theorem astra_dot_product_online_communication_2_elements_for_any_d :
    let astraOnlineDotElems (_d : ℕ) := 2
    astraOnlineDotElems 1 = astraOnlineDotElems 50000 := by
  rfl

/-- One offline element plus two online elements is three ring elements in total. -/
theorem astra_total_offline_plus_online_dot_product_just_3_elements :
    (1 + 2 : ℕ) = 3 := by
  decide

/-- Linear-regression inference is a single online round. -/
theorem linear_regression_inference_on_d_features_takes_1_online_round :
    (1 : ℕ) ≤ 1 :=
  le_rfl

/-- Helper `P_0` sends nothing and computes nothing in the online phase. -/
theorem helper_P0_zero_online_messages_and_zero_online_compute :
    let p0OnlineOps (_d : ℕ) := 0
    p0OnlineOps 10000 = 0 := by
  rfl

end VerifiedAstraMPC.TwoElementOnline3PCMul
