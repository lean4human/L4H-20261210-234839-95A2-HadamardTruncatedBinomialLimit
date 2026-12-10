import Mathlib

def wishpool_target_prop : Prop :=
  let digamma := fun z : ℂ => deriv Complex.Gamma z / Complex.Gamma z
  let isHadamard := fun H : ℂ → ℂ =>
    Differentiable ℂ H ∧
      (∀ m : ℕ, H ((m : ℂ) + 1) = (m.factorial : ℂ)) ∧
      ∀ y : ℂ, (∀ m : ℕ, y ≠ (m : ℂ) + 1) →
        H y = (digamma (1 - y / 2) - digamma ((1 - y) / 2)) /
          (2 * Complex.Gamma (1 - y))
  let truncation := fun (x : ℂ) (n : ℕ) =>
    Complex.exp ((x + 1) * (Real.log (n : ℝ) : ℂ)) *
      (Finset.sum (Finset.range (n + 1)) fun k =>
        ((-1 : ℂ) ^ k / ((n : ℂ) + (k : ℂ))) * Ring.choose x k)
  (∃ H : ℂ → ℂ, isHadamard H) ∧
    ∀ H : ℂ → ℂ, isHadamard H →
      ∀ x : ℂ, Filter.Tendsto (truncation x) Filter.atTop (nhds (H (x + 1)))
