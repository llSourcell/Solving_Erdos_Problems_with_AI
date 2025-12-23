/-
Attempted formalization of the strong Erdős Problem #124 (general variant).

We follow the "greedy gap" outline:
- Representable numbers are sums of distinct allowed powers with exponent ≥ 1.
- `nextRepresentable` and `gap` measure the next reachable number.
- A (hard) density argument should bound gaps; combined with `gcd = 1` this
  should force gaps to be eventually 1. We isolate the hard analytic step in
  a single lemma with `sorry`, keeping the rest of the logic total.

References for context (problem statements, not proofs):
- https://www.erdosproblems.com/124
- https://xenaproject.wordpress.com/2025/12/05/formalization-of-erdos-problems/
- https://github.com/google-deepmind/formal-conjectures
-/

import Mathlib.NumberTheory.Basic
import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Rat.Defs

namespace ErdosAI

open scoped BigOperators
open Finset
open Classical

attribute [local instance] Classical.propDecidable

/-- A number is representable if it is a sum of distinct powers `d^e` with
    `d ∈ bases` and exponent `e ≥ 1`. -/
def Representable (bases : Finset ℕ) (n : ℕ) : Prop :=
  ∃ terms : Finset (ℕ × ℕ),
    (∀ t ∈ terms, t.fst ∈ bases ∧ 1 ≤ t.snd) ∧
    n = terms.sum (fun t => t.fst ^ t.snd)

/-- Density condition: Σ (1/(d-1)) over bases is at least 1 (as a rational). -/
def densityCondition (bases : Finset ℕ) : Prop :=
  (bases.sum fun d => (1 : ℚ) / ((d : ℚ) - 1)) ≥ 1

/-- GCD condition for the bases. -/
def gcdCondition (bases : Finset ℕ) : Prop :=
  bases.fold Nat.gcd 0 id = 1

/-- Minimal next representable number above `n` (noncomputable, via choice).
If no such number exists, defaults to `n`. -/
noncomputable def nextRepresentable (bases : Finset ℕ) (n : ℕ) : ℕ :=
  if h : ∃ m, n < m ∧ Representable bases m then Nat.find h else n

/-- Gap from `n` to the next representable number. If no next representable
exists, the gap is `0`. -/
noncomputable def gap (bases : Finset ℕ) (n : ℕ) : ℕ :=
  nextRepresentable bases n - n

lemma nextRepresentable_spec {bases : Finset ℕ} {n : ℕ}
    (h : ∃ m, n < m ∧ Representable bases m) :
    n < nextRepresentable bases n ∧ Representable bases (nextRepresentable bases n) := by
  classical
  have hnext : nextRepresentable bases n = Nat.find h := by simp [nextRepresentable, h]
  have hprop : n < Nat.find h ∧ Representable bases (Nat.find h) := Nat.find_spec h
  simpa [hnext] using hprop

/-- If the gap is exactly `1`, then `n+1` is representable. -/
lemma gap_eq_one_repr_succ {bases : Finset ℕ} {n : ℕ} (hgap : gap bases n = 1) :
    Representable bases (n + 1) := by
  classical
  unfold gap at hgap
  by_cases h : ∃ m, n < m ∧ Representable bases m
  · have hspec := nextRepresentable_spec (bases := bases) (n := n) h
    rcases hspec with ⟨hgt, hrepr⟩
    have hgap' : nextRepresentable bases n - n = 1 := by simpa [gap, nextRepresentable, h] using hgap
    have hle : n ≤ nextRepresentable bases n := Nat.le_of_lt hgt
    have hnext : nextRepresentable bases n = n + 1 := by
      calc
        nextRepresentable bases n
            = nextRepresentable bases n - n + n := (Nat.sub_add_cancel hle).symm
        _ = 1 + n := by simp [hgap']
        _ = n + 1 := by ac_rfl
    simpa [hnext] using hrepr
  · -- No representable above `n` would force gap `0`, contradicting `gap = 1`.
    have hgap' : n - n = 1 := by simpa [gap, nextRepresentable, h] using hgap
    have hcontr : False := by simpa using hgap'
    exact hcontr.elim

/-- Stage 1 (analytic): density of bases implies uniformly bounded gaps. -/
lemma density_implies_bounded_gaps
    (bases : Finset ℕ)
    (hDensity : densityCondition bases) :
    ∃ C, ∀ n, gap bases n ≤ C := by
  classical
  -- Greedy sketch: let `C` be the maximum base; if a gap exceeded `C`, pick
  -- the largest power of some `d` that fits in the gap to contradict minimality.
  let C := bases.sup id
  refine ⟨C, ?_⟩
  intro n
  -- Detailed quantitative bound uses the density inequality; left as the
  -- analytic heart of the argument.
  sorry

/-- Stage 2 (number-theoretic): bounded gaps + gcd = 1 force eventual gap = 1. -/
lemma gcd_implies_eventual_gap_one
    (bases : Finset ℕ)
    (hGCD : gcdCondition bases)
    (hBound : ∃ C, ∀ n, gap bases n ≤ C) :
    ∃ N, ∀ n ≥ N, gap bases n = 1 := by
  classical
  rcases hBound with ⟨C, hC⟩
  -- Idea: use gcd = 1 to combine representable shifts and bounded gaps to cover
  -- all congruence classes past some threshold; then minimality of gaps forces 1.
  sorry

/-- Main theorem: beyond some `N`, every integer is representable. -/
theorem erdos_124_strong
    (bases : Finset ℕ)
    (hDensity : densityCondition bases)
    (hGCD : gcdCondition bases)
    (hmin : ∀ d ∈ bases, 2 ≤ d) :
    ∃ N, ∀ n ≥ N, Representable bases n := by
  classical
  let _ := hmin
  -- hmin currently unused; kept for alignment with the problem statement.
  have hBound := density_implies_bounded_gaps (bases := bases) hDensity
  have hGap1 := gcd_implies_eventual_gap_one (bases := bases) hGCD hBound
  rcases hGap1 with ⟨N0, hGap⟩
  -- Once gaps are 1 beyond N0, every integer beyond N0+1 is representable.
  refine ⟨N0 + 1, ?_⟩
  intro n hn
  have hn' : n - 1 ≥ N0 := by
    exact (Nat.sub_le_sub_right hn 1)
  have hgap1 : gap bases (n - 1) = 1 := hGap _ hn'
  have hrepr := gap_eq_one_repr_succ (bases := bases) (n := n - 1) hgap1
  -- `gap = 1` on `n-1` yields representability of `(n-1)+1 = n`.
  have hnpos : 1 ≤ n := by
    have : N0 + 1 ≤ n := hn
    exact le_trans (Nat.succ_le_succ (Nat.zero_le _)) this
  have hrew : n - 1 + 1 = n := Nat.sub_add_cancel hnpos
  simpa [hrew] using hrepr

end ErdosAI

