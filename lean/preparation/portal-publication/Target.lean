import Mathlib

/-- The least positive order of a complete graph with the two-color Ramsey property. -/
noncomputable def erdos566VertexRamseyNumber {p n : ℕ}
    (G : SimpleGraph (Fin p)) (H : SimpleGraph (Fin n)) : ℕ :=
  sInf {N : ℕ | 0 < N ∧
    ∀ red : SimpleGraph (Fin N), G.IsContained red ∨ H.IsContained redᶜ}

/-- Erdős Problem 566, in the affirmative direction. -/
def wishpool_target_prop : Prop :=
  ∀ (p : ℕ) (G : SimpleGraph (Fin p)),
    (∀ W : Finset (Fin p), 2 ≤ W.card →
      (G.induce (W : Set (Fin p))).edgeSet.ncard ≤ 2 * W.card - 3) →
    ∃ C : ℝ, 0 < C ∧
      ∀ (n : ℕ) (H : SimpleGraph (Fin n)), 0 < n →
        (∀ v : Fin n, ∃ w : Fin n, H.Adj v w) →
        (erdos566VertexRamseyNumber G H : ℝ) ≤ C * (H.edgeSet.ncard : ℝ)
