module

public import Mathlib

/-!
# Crossing the 2K barrier for the lonely runner conjecture: Palomar challenge surface

Statement-only module (`<= 70` lines, importing Lean core and Mathlib only).
Every theorem declared here is proved unconditionally in `Solution.lean` using only
`[propext, Classical.choice, Quot.sound]`, with zero `sorryAx` and zero `native_decide`.
-/

@[expose] public section

namespace LonelyRunner

/-- `‖x‖`: distance from the real `x` to the nearest integer. -/
noncomputable def dist1 (x : ℝ) : ℝ := |x - round x|

/-- **Crossing 2K (`2K + 3` prime):** every `K`-subset of `[1, 2K + 2]` clears `1 / (K + 1)`. -/
theorem hasLR_of_two_mul_add_three_prime {K : ℕ} (hp : (2 * K + 3).Prime)
    {V : Finset ℕ} (hcard : V.card = K) (hV : ∀ v ∈ V, 1 ≤ v ∧ v ≤ 2 * K + 2) :
    ∃ t : ℝ, ∀ v ∈ V, 1 / ((K : ℝ) + 1) ≤ dist1 (t * (v : ℝ)) := by sorry

/-- **Punctured triple-width box (`2K + 3` prime):** every `K`-subset of `[1, 3K + 2] \ {2K + 3}` clears `1 / (K + 1)`. -/
theorem hasLR_punctured_triple_box_base {K : ℕ} (hp : (2 * K + 3).Prime)
    {V : Finset ℕ} (hcard : V.card = K)
    (hV : ∀ v ∈ V, 1 ≤ v ∧ v ≤ 3 * K + 2 ∧ v ≠ 2 * K + 3) :
    ∃ t : ℝ, ∀ v ∈ V, 1 / ((K : ℝ) + 1) ≤ dist1 (t * (v : ℝ)) := by sorry

/-- **Punctured triple-width box (`2K + 3` and `K + 1` prime):** extends to `[1, 3K + 3] \ {2K + 3}`. -/
theorem hasLR_punctured_triple_box_prime_succ {K : ℕ} (hp : (2 * K + 3).Prime)
    (hK1 : (K + 1).Prime) {V : Finset ℕ} (hcard : V.card = K)
    (hV : ∀ v ∈ V, 1 ≤ v ∧ v ≤ 3 * K + 3 ∧ v ≠ 2 * K + 3) :
    ∃ t : ℝ, ∀ v ∈ V, 1 / ((K : ℝ) + 1) ≤ dist1 (t * (v : ℝ)) := by sorry

/-- **Prime-offset window:** when `D = 2(K + 1) + c` is prime (`1 ≤ c ≤ (K + 1)/3`), every `K`-subset of `[1, 2(K + 1) - 2c + 2]` clears `1 / (K + 1)`. -/
theorem hasLR_of_prime_offset {K c : ℕ} (hc1 : 1 ≤ c) (hc3 : 3 * c ≤ K + 1)
    (hD_prime : (2 * (K + 1) + c).Prime)
    {V : Finset ℕ} (hcard : V.card = K)
    (hV : ∀ v ∈ V, 1 ≤ v ∧ v ≤ 2 * (K + 1) - 2 * c + 2) :
    ∃ t : ℝ, ∀ v ∈ V, 1 / ((K : ℝ) + 1) ≤ dist1 (t * (v : ℝ)) := by sorry

end LonelyRunner
