-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.Graph.CayleyGraphs.MultipartiteAbelianCayley

theorem wishpool_solution : wishpool_target_prop := by
  intro k a hk ha _hunbalanced
  exact D5.S3.Combinatorics.Graph.CayleyGraphs.MultipartiteAbelianCayley.result a hk ha
