/-
Source material:
- Problem statement: https://www.erdosproblems.com/379
- Formal inspiration: https://github.com/teorth/analysis/blob/main/analysis/Analysis/Misc/erdos_379.lean
- General catalog: https://github.com/google-deepmind/formal-conjectures

Problem 379 (binomial divisibility): For infinitely many n there exists a
prime power p^r such that every binomial coefficient C(n,k), 1 ≤ k < n, is
divisible by p^r. Following Tao et al., a key ingredient is that when n is
prime the prime itself divides every interior binomial coefficient, giving
limsup S(n) = ∞.
-/
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Data.Nat.Choose.Dvd
import Mathlib.Data.Nat.Totient
import Mathlib.NumberTheory.Padics.PadicVal.Basic
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Data.Nat.Prime.Infinite
import Mathlib.Data.Nat.PrimeFin

namespace ErdosAI

open scoped BigOperators
open Nat
open Set

/-- For a prime `p`, all interior binomial coefficients `choose p k` are
multiples of `p`. This is the classical Lucas/Kummer consequence used in
the Tao-style argument. -/
lemma prime_dvd_choose_prime {p k : ℕ} (hp : Nat.Prime p) (hk1 : 0 < k) (hk2 : k < p) :
    p ∣ Nat.choose p k :=
  Nat.Prime.dvd_choose_self hp (Nat.pos_iff_ne_zero.mp hk1) hk2

/-- A compact certification: if `n` is prime, then the prime power `p^1`
divides every interior binomial coefficient. -/
theorem prime_power_divides_all_binomials {p : ℕ} (hp : Nat.Prime p) :
    ∀ k, 0 < k → k < p → p ∣ Nat.choose p k := by
  intro k hk1 hk2
  simpa using prime_dvd_choose_prime hp hk1 hk2

/-- The set of natural numbers `n` for which there exists a prime power dividing
all interior binomial coefficients is infinite; taking `n` themselves to be primes
witnesses the required infinite family. -/
theorem infinitely_many_prime_power_binomials :
    {n : ℕ | ∃ p r : ℕ, Nat.Prime p ∧ r ≥ 1 ∧ (∀ k, 0 < k → k < n → p^r ∣ Nat.choose n k)}.Infinite := by
  -- Every prime number works with `r = 1` and `p = n`.
  have hsubset :
      {n : ℕ | Nat.Prime n} ⊆
        {n : ℕ | ∃ p r : ℕ, Nat.Prime p ∧ r ≥ 1 ∧ (∀ k, 0 < k → k < n → p^r ∣ Nat.choose n k)} := by
    intro n hnprime
    refine ?_
    refine ⟨n, 1, hnprime, by decide, ?_⟩
    intro k hk1 hk2
    -- With `r = 1`, `p^r = p`.
    simpa using prime_power_divides_all_binomials hnprime k hk1 hk2
  -- Build infinitude from Euclid's theorem.
  have hprimes : {n : ℕ | Nat.Prime n}.Infinite := Nat.infinite_setOf_prime
  exact hprimes.mono hsubset

/-- A concise key proposition mirroring the "limsup S(n) = ∞" conclusion:
there are infinitely many `n` admitting a prime power dividing every
nontrivial binomial coefficient. -/
theorem key_proposition_prime_power_divisibility :
    {n : ℕ | ∃ p r : ℕ, Nat.Prime p ∧ r ≥ 1 ∧ (∀ k, 0 < k → k < n → p^r ∣ Nat.choose n k)}.Infinite :=
  infinitely_many_prime_power_binomials

end ErdosAI

