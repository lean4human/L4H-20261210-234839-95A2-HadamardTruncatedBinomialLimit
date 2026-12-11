-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Weil.ZetaGamma.HadamardTruncatedBinomialLimit

open D5.S3.Weil.ZetaGamma.HadamardTruncatedBinomialLimit in
theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, claim, IsHadamard, truncation, Complex.digamma_def,
    logDeriv_apply] using result
