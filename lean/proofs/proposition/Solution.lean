-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Weil.ZetaGamma.HadamardTruncatedBinomialLimit

open D5.S3.Weil.ZetaGamma.HadamardTruncatedBinomialLimit in
theorem wishpool_solution : wishpool_target_prop := by
  have digamma_eq :
      Complex.digamma = (fun z : ℂ => deriv Complex.Gamma z / Complex.Gamma z) := by
    funext z
    rw [Complex.digamma_def, logDeriv_apply]
  have hadamard_iff (H : ℂ → ℂ) :
      IsHadamard H ↔
        let digamma := fun z : ℂ => deriv Complex.Gamma z / Complex.Gamma z
        Differentiable ℂ H ∧
          (∀ m : ℕ, H ((m : ℂ) + 1) = (m.factorial : ℂ)) ∧
          ∀ y : ℂ, (∀ m : ℕ, y ≠ (m : ℂ) + 1) →
            H y = (digamma (1 - y / 2) - digamma ((1 - y) / 2)) /
              (2 * Complex.Gamma (1 - y)) := by
    rw [IsHadamard, digamma_eq]
  have truncation_eq (x : ℂ) :
      truncation x = fun n : ℕ =>
        Complex.exp ((x + 1) * (Real.log (n : ℝ) : ℂ)) *
          (Finset.sum (Finset.range (n + 1)) fun k =>
            ((-1 : ℂ) ^ k / ((n : ℂ) + (k : ℂ))) * Ring.choose x k) := by
    rfl
  have upstream := D5.S3.Weil.ZetaGamma.HadamardTruncatedBinomialLimit.result
  unfold claim at upstream
  unfold wishpool_target_prop
  refine ⟨?_, ?_⟩
  · obtain ⟨H, hH⟩ := upstream.1
    exact ⟨H, (hadamard_iff H).mp hH⟩
  · intro H hH x
    have hLimit := upstream.2 H ((hadamard_iff H).mpr hH) x
    rw [truncation_eq x] at hLimit
    exact hLimit
