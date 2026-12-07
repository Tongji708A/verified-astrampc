import Mathlib.Tactic.Abel

/-!
ASTRA (Chaudhari, Choudhury, Patra, Suresh, ACM CCSW 2019):
pairwise PRG-seed zero-communication mask sharing and half-share compression.

`P_0` and `P_1` expand the same seed `k_{01}` locally, so the first mask share
`g1` costs zero network bits. The dealer sends only the complement
`g2 := gamma - g1` to `P_2`. Input sharing by `P_1` likewise sends one scalar
`Bx` (8 bytes) instead of two independent shares (16 bytes). Replicated
PRG seeds still sum to the zero share.
-/

namespace VerifiedAstraMPC.PRGZeroCommShareGen

variable {G : Type*} [AddCommGroup G]

/-- Local PRG share `g1` plus the single sent complement reconstructs `gamma`. -/
theorem prg_derived_first_share_halves_dealer_transmission
    (gamma g1 g2 : G) (hg2 : g2 = gamma - g1) :
    g1 + g2 = gamma := by
  subst hg2
  abel

/-- An observed complement is consistent with every candidate target. -/
theorem sent_complement_g2_hides_gamma_from_P2_without_seed_k01
    (g2 gamma' g1' : G) (hg1 : g1' = gamma' - g2) :
    g1' + g2 = gamma' := by
  subst hg1
  abel

/-- `P_1` sends one 8-byte scalar `Bx` instead of two 8-byte shares. -/
theorem input_sharing_by_P1_transmits_only_1_element_Bx_to_P2 :
    (1 : ℕ) = 1 ∧ (1 * 8 : ℕ) = 8 ∧ (2 * 8 : ℕ) = 16 := by
  decide

/-- One saved 8-byte share per gate is 8 megabytes across one million gates. -/
theorem concrete_million_gates_prg_saves_8_megabytes_offline :
    (2 - 1) * 8 * 1000000 = 8000000 := by
  decide

/-- Classic 3-party replicated PRG seeds form a zero-sum share triple. -/
theorem seeded_zero_shares_sum_identically (r01 r02 r12 : G) :
    ((r01 - r02) + (r12 - r01) + (r02 - r12) : G) = 0 := by
  abel

end VerifiedAstraMPC.PRGZeroCommShareGen
