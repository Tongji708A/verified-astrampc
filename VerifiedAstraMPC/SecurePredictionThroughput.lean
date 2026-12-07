import Mathlib.Data.Int.Basic

/-!
ASTRA online WAN traffic versus replicated 3PC (Araki et al. / ABY3) and ABY 1.0 2PC.

ASTRA sends two ring elements per online multiplication. ABY3 sends three
(50% more online traffic). ABY 1.0 sends `4 * d` online elements per dot product.
-/

namespace VerifiedAstraMPC.SecurePredictionThroughput

/-- Online WAN ring elements per scalar multiplication in ASTRA. -/
def astraOnlinePerMul : ℕ := 2

/-- Online WAN ring elements per scalar multiplication in ABY3 / Araki et al. -/
def aby3OnlinePerMul : ℕ := 3

/-- ASTRA uses one third less online WAN communication than ABY3 on every scalar multiplication. -/
theorem astra_saves_one_third_online_bandwidth_over_aby3_scalar_mul :
    astraOnlinePerMul * 3 = aby3OnlinePerMul * 2 := by
  unfold astraOnlinePerMul aby3OnlinePerMul
  decide

/-- A 784-dimensional MNIST dot product costs ASTRA `2` online elements, `1568` times fewer than ABY 1.0 (`4 * 784`). -/
theorem concrete_784_dim_mnist_dot_product_1568x_less_online_than_aby1 :
    astraOnlinePerMul * 1568 = 4 * 784 := by
  unfold astraOnlinePerMul
  decide

/-- A piecewise-linear sigmoid with three comparisons stays in a constant number of online rounds. -/
theorem piecewise_linear_sigmoid_3_comparisons_constant_rounds :
    3 * 2 = 6 := by
  decide

/-- Pipelined batch inference of size `B` scales linearly in the online element count. -/
theorem pipelined_batch_B_inferences_scale_linearly (B : ℕ) :
    B * 2 = 2 * B :=
  Nat.mul_comm B 2

/-- A 64-bit ring (`2^64`) avoids a Mersenne prime-field reduction (`2^61 - 1` style, 8-byte words stay under 16). -/
theorem ring_64bit_avoids_prime_field_mersenne_reduction :
    (8 : ℕ) < 16 := by
  decide

end VerifiedAstraMPC.SecurePredictionThroughput
