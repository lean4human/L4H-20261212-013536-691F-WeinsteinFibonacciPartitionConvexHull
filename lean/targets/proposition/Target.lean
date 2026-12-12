import Mathlib

open scoped BigOperators

def wishpool_target_prop : Prop :=
  let f (j : ℕ) : ℕ := Nat.fib (j + 1)
  let weight (s : Finset ℕ) : ℕ := ∑ j ∈ s, f j
  let isPartition (n : ℕ) (s : Finset ℕ) : Prop :=
    (∀ j ∈ s, 1 ≤ j) ∧ weight s = n
  let partitionCount (n : ℕ) : ℕ := Nat.card {s : Finset ℕ // isPartition n s}
  let left (i : ℕ) : ℤ := (f i : ℤ) - 1
  let right (i : ℕ) : ℤ := (f (i + 1) : ℤ) - 1
  let interval (i : ℕ) : Set ℤ := Set.Icc (left i) (right i)
  let beta (i : ℕ) : ℕ := i % 2
  let qIndices (i : ℕ) : Finset ℕ := Finset.Icc 1 (i / 2 - 2)
  let reflect (i : ℕ) (n : ℤ) : ℤ := (f (i + 2) : ℤ) - 2 - n
  let b1 (i q : ℕ) : ℤ := left i + (f q : ℤ) ^ 2
  let b2 (i q : ℕ) : ℤ :=
    left i + (f q : ℤ) * (f (q + 1) : ℤ) + 2 * (-1 : ℤ) ^ (q + 1)
  let reflectedIndices (i : ℕ) (base : ℕ → ℤ) : Finset ℤ :=
    (qIndices i).image base ∪ (qIndices i).image (fun q => reflect i (base q))
  let B1 (i : ℕ) : Finset ℤ := reflectedIndices i (b1 i)
  let B2 (i : ℕ) : Finset ℤ := reflectedIndices i (b2 i)
  let endpoints (i : ℕ) : Finset ℤ := {left i, right i}
  let displayed (i : ℕ) : Finset ℤ :=
    if beta i = 0 then endpoints i ∪ B1 i ∪ B2 i else endpoints i ∪ B1 i
  let point (n : ℤ) : ℝ × ℝ := ((n : ℝ), (partitionCount n.toNat : ℝ))
  ∀ i : ℕ, 7 < i →
    convexHull ℝ (point '' interval i) = convexHull ℝ (point '' (displayed i : Set ℤ))
