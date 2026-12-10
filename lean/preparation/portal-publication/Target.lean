import Mathlib

open scoped BigOperators

def wishpool_target_prop : Prop :=
  let lift := fun (f : ℕ+ → ℂ) (n : ℕ) =>
    if hn : 0 < n then f ⟨n, hn⟩ else 0
  let square := fun (f : ℕ+ → ℂ) (n : ℕ) =>
    ∑ i ∈ Finset.Icc 1 n, ∑ k ∈ Finset.Icc 1 n,
      lift f (Nat.gcd i n / Nat.gcd (Nat.gcd i k) n)
  let H := fun (m : ℕ) =>
    ∑ e ∈ m.divisors, (e : ℂ) * (Nat.totient e : ℂ)
  (∀ (f : ℕ+ → ℂ) (n : ℕ), 0 < n →
    square f n = ∑ d ∈ n.divisors, lift f d * (Nat.totient d : ℂ) * H (n / d)) ∧
  (∀ f : ℕ+ → ℂ,
    (f 1 = 1 ∧ ∀ a b : ℕ+, Nat.Coprime a.val b.val → f (a * b) = f a * f b) →
      square f 1 = 1 ∧ ∀ a b : ℕ, 0 < a → 0 < b → Nat.Coprime a b →
        square f (a * b) = square f a * square f b) ∧
  (∀ n : ℕ, 0 < n →
    square (fun d : ℕ+ => (d.val : ℂ)) n =
      ((∑ i ∈ Finset.Icc 1 n, ∑ k ∈ Finset.Icc 1 n,
        Nat.gcd i n / Nat.gcd (Nat.gcd i k) n : ℕ) : ℂ))
