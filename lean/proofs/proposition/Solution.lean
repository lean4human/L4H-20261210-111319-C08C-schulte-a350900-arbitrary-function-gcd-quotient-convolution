-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.ArithSums.SchulteArbitraryGcdQuotientConvolution

open D5.S3.ArithSums.SchulteArbitraryGcdQuotientConvolution (result)

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  refine ⟨?_, ?_, ?_⟩
  · intro f n hn
    exact (result f).1 n hn
  · intro f hf
    exact (result f).2.1 hf
  · intro n _hn
    exact (result (fun d : ℕ+ => (d.val : ℂ))).2.2.2 n
