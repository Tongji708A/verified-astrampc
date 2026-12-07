import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
ASTRA symmetric `+ Bx * By` double-addition: both evaluators add the full
masked product term, so the reconstructed output is off by `Bx * By`.
Halving that term is unavailable in `ℤ` modulo `2 ^ 64`, since `2` has no
multiplicative inverse there. The protocol therefore places `0` at `P_1` and
the full `Bx * By` at `P_2`.
-/

namespace VerifiedAstraMPC.AstraMPCSoundnessExtractor

variable {R : Type*} [CommRing R]

/-- Both parties adding `Bx * By` leaves the reconstruction off by that product. -/
theorem symmetric_addition_of_Bx_By_at_both_evaluators_corrupts_output_by_Bx_By
    (x y ax1 ax2 ay1 ay2 g1 g2 az1 az2 Bx By : R)
    (hBx : Bx = x + ax1 + ax2)
    (hBy : By = y + ay1 + ay2)
    (h_g : g1 + g2 = (ax1 + ax2) * (ay1 + ay2)) :
    let buggyZ1 := Bx * By - Bx * ay1 - By * ax1 + g1 + az1
    let buggyZ2 := Bx * By - Bx * ay2 - By * ax2 + g2 + az2
    (buggyZ1 + buggyZ2) - (x * y + (az1 + az2)) = Bx * By := by
  have hg := h_g
  subst hBx hBy
  linear_combination hg

/-- `2` has no inverse modulo `2 ^ 64`, so a half-and-half split is impossible. -/
theorem two_has_no_multiplicative_inverse_in_mod_2_pow_64_forbidding_half_Bx_By_split :
    ∀ inv2 : ℕ, (2 * inv2) % (2 ^ 64) ≠ 1 := by
  intro inv2
  omega

/-- Integer division drops the low bit of the odd product `3 * 5 = 15`. -/
theorem odd_product_Bx_By_loses_lsb_under_integer_divide_by_2 :
    let Bx : ℕ := 3
    let By : ℕ := 5
    Bx * By = 15 ∧ (Bx * By / 2) + (Bx * By / 2) = 14 ∧ 14 ≠ Bx * By := by
  decide

/-- The asymmetric split `0 + 1 · 15` recovers the odd product exactly. -/
theorem asymmetric_0_plus_1_split_exact_on_odd_15 :
    (0 + 15 : ℕ) = 15 := by
  decide

end VerifiedAstraMPC.AstraMPCSoundnessExtractor
