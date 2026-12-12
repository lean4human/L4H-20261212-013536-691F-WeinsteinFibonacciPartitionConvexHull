-- trureturing-ref: 78e7aa03a4c5a8a24a24a6b8bd604b1851336731
import Target
import D5.S1.Digit.WeinsteinPartitions.ConvexHullRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  change ¬ D5.S1.Digit.WeinsteinPartitions.ConvexHullRefutation.claim
  exact D5.S1.Digit.WeinsteinPartitions.ConvexHullRefutation.result
