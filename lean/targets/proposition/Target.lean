import Mathlib

def wishpool_target_prop : Prop := (
by
  classical
  let hasRep (m j : ℕ) : Prop :=
    2 ≤ j ∧
      ∃ a : Fin j → ℕ,
        StrictMono a ∧
        (∀ i : Fin j, 1 ≤ a i) ∧
        (∀ i : Fin j, i.val + 1 = j → a i = m) ∧
        (∃ y : ℕ, (Finset.univ.prod (fun i : Fin j => (a i).factorial)) = y ^ 2)
  let needsExactly (k m : ℕ) : Prop :=
    2 ≤ m ∧ hasRep m k ∧
      ∀ j : ℕ, 2 ≤ j → j < k → ¬ hasRep m j
  let count (k n : ℕ) : ℕ :=
    ((Finset.Icc 1 n).filter (needsExactly k)).card
  exact ∃ L : ℝ,
    Filter.Tendsto (fun n : ℕ => (count 6 n : ℝ) / (n : ℝ))
      Filter.atTop (nhds L)

)
