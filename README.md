# Crossing the 2K barrier for the lonely runner conjecture (Palomar Registry package)

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25305946.svg)](https://doi.org/10.5281/zenodo.25305946)

Standalone Lean 4 (`v4.36.0`) + Mathlib Lake package formatted for mechanical [`leanprover/comparator`](https://github.com/leanprover/comparator) verification in the [Palomar Registry](https://palomar-registry.org/).

## Relationship to companion Lean development

All proof modules in `LonelyRunner/` (`BoundedBeyond2K.lean`, `BoundedLRC.lean`, `Defs.lean`, `Level1Cover.lean`, `Shift.lean`, `SmallLRC.lean`, and `UpTo15/Level1Bridge.lean`) were developed by the same author (David H. Silver) as part of the companion Lean 4 archives accompanying *The lonely runner conjecture for 19 runners and unconditional Lean 4 companion theorems* ([doi:10.5281/zenodo.24822931](https://doi.org/10.5281/zenodo.24822931), release `k18-v1.0.0`) and *Subproblems, machinery, barriers, and new bounds across the lonely runner conjecture* ([doi:10.5281/zenodo.25305946](https://doi.org/10.5281/zenodo.25305946), release `v2.0.0` at [github.com/silverdavi/lonely-runner](https://github.com/silverdavi/lonely-runner)). Those author-developed modules are adapted into this standalone package by adding Lean 4.36.0 `module` headers and an explicit `Challenge.lean` / `Solution.lean` specification surface for `leanprover/comparator`.

*Prior Lean 4 work on `[1, 2m]`:* Within `LonelyRunner/BoundedLRC.lean`, the `2n + 1` prime special case `hasLR_of_two_mul_add_one_prime` matches Theorem D (`dense_floor_of_prime`) previously formalized in Lean 4 by Vico Bonfioli in [`ElVec1o/lonely-runner-covering`](https://github.com/ElVec1o/lonely-runner-covering) v1.0.0 (17 Oct 2026, [doi:10.5281/zenodo.23435305](https://doi.org/10.5281/zenodo.23435305)), whose v1.1.0 release (9 Nov 2026, [doi:10.5281/zenodo.24088074](https://doi.org/10.5281/zenodo.24088074)) also provides a Lean-verified table proving the `[1, 2m]` bound for every `2 ≤ m ≤ 126`.

## Theorems certified by Comparator (`Challenge.lean` / `Solution.lean`)

Here `dist1 (x : ℝ) = |x - round x|` denotes the distance from a real number `x` to the nearest integer.

1. **Crossing `2K` when `2K + 3` is prime (`LonelyRunner.hasLR_of_two_mul_add_three_prime`).**
   For every natural number `K` such that `2 * K + 3` is prime and every `K`-element finite set `V : Finset ℕ` (`V.card = K`) satisfying `1 ≤ v ∧ v ≤ 2 * K + 2` for all `v ∈ V`, there exists `t : ℝ` such that `1 / ((K : ℝ) + 1) ≤ dist1 (t * v)` for all `v ∈ V`.

2. **Punctured triple-width box when `2K + 3` is prime (`LonelyRunner.hasLR_punctured_triple_box_base`).**
   For every natural number `K` such that `2 * K + 3` is prime and every `K`-element finite set `V : Finset ℕ` (`V.card = K`) satisfying `1 ≤ v ∧ v ≤ 3 * K + 2 ∧ v ≠ 2 * K + 3` for all `v ∈ V`, there exists `t : ℝ` such that `1 / ((K : ℝ) + 1) ≤ dist1 (t * v)` for all `v ∈ V`.

3. **Extended punctured triple-width box when `2K + 3` and `K + 1` are both prime (`LonelyRunner.hasLR_punctured_triple_box_prime_succ`).**
   For every natural number `K` such that both `2 * K + 3` and `K + 1` are prime and every `K`-element finite set `V : Finset ℕ` (`V.card = K`) satisfying `1 ≤ v ∧ v ≤ 3 * K + 3 ∧ v ≠ 2 * K + 3` for all `v ∈ V`, there exists `t : ℝ` such that `1 / ((K : ℝ) + 1) ≤ dist1 (t * v)` for all `v ∈ V`.

4. **General prime-offset window (`LonelyRunner.hasLR_of_prime_offset`).**
   For all natural numbers `K` and `c` satisfying `1 ≤ c`, `3 * c ≤ K + 1`, and `(2 * (K + 1) + c).Prime`, and every `K`-element finite set `V : Finset ℕ` (`V.card = K`) satisfying `1 ≤ v ∧ v ≤ 2 * (K + 1) - 2 * c + 2` for all `v ∈ V`, there exists `t : ℝ` such that `1 / ((K : ℝ) + 1) ≤ dist1 (t * v)` for all `v ∈ V`.
