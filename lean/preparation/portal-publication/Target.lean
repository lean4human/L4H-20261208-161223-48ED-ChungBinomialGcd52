import Mathlib

/-- A largest prime power at most `n`, together with its prime base and positive exponent. -/
def chungMaxPrimePower (n P p e : ℕ) : Prop :=
  p.Prime ∧ 0 < e ∧ P = p ^ e ∧ P ≤ n ∧
    ∀ q f : ℕ, q.Prime → 0 < f → q ^ f ≤ n → q ^ f ≤ P

/-- The binomial coefficients at coprime indices in the strict central band. -/
def chungCentralCoprimeBinomials (n P : ℕ) : Finset ℕ :=
  ((Finset.range (n + 1)).filter fun k =>
    n - P < k ∧ k < P ∧ n.Coprime k).image (Nat.choose n)

/-- Chung, arXiv:2612.11603v1, Conjecture 5.2. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 2 < n → Odd n → ¬ IsPrimePow n →
    ∀ P p e : ℕ, chungMaxPrimePower n P p e →
      (chungCentralCoprimeBinomials n P).gcd id = n * p
