/-
Source material:
- Problem statement: https://www.erdosproblems.com/64
- General catalog: https://github.com/google-deepmind/formal-conjectures

Erdős–Gyárfás Conjecture (Problem 64): Every finite graph with minimum
degree at least 3 has a cycle whose length is a power of 2.
-/
import Mathlib.Combinatorics.SimpleGraph.Basic
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected

namespace ErdosAI

open scoped BigOperators

variable {V : Type*}

/-- A natural number is a power of two if it is `2^m` for some exponent. -/
def isPowerOfTwo (n : ℕ) : Prop := ∃ m : ℕ, n = 2 ^ m

/-- Alias for the standard minimum degree of a finite simple graph. -/
def minDegree (G : SimpleGraph V) [Fintype V] [DecidableRel G.Adj] : ℕ := G.minDegree

/-- `G` has a cycle whose length is a power of two. -/
def hasCycleOfPowerOfTwoLength (G : SimpleGraph V) [DecidableRel G.Adj] : Prop :=
  ∃ (v : V) (w : G.Walk v v), w.IsCycle ∧ isPowerOfTwo w.length

/--
Erdős–Gyárfás Conjecture: every finite graph with `δ(G) ≥ 3` contains
a cycle whose length is a power of two. This remains open.
-/
theorem erdos_gyarfas_conjecture (G : SimpleGraph V) [Fintype V] [DecidableEq V]
    [DecidableRel G.Adj] (hdeg : 3 ≤ minDegree G) : hasCycleOfPowerOfTwoLength G := by
  -- The conjecture is open; no proof is known.
  sorry

end ErdosAI

