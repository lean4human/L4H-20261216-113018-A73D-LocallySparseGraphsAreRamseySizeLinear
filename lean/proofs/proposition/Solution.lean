import Target
import Erdos566.Disproof

/-- The Ramsey number allowing zero is bounded by the least positive host order. -/
private theorem palomarRamsey_le_positiveRamsey {p n : ℕ}
    (G : SimpleGraph (Fin p)) (H : SimpleGraph (Fin n)) :
    SimpleGraph.graphRamsey G H ≤ erdos566VertexRamseyNumber G H := by
  change sInf {N : ℕ | Erdos566.RamseyProperty G H N} ≤
    sInf {N : ℕ | 0 < N ∧ Erdos566.RamseyProperty G H N}
  apply csInf_le_csInf'
  · obtain ⟨N, hN⟩ := Erdos566.ramseyProperty_exists p n G H
    exact ⟨N + 1, Nat.succ_pos N, Erdos566.ramseyProperty_mono (Nat.le_succ N) hN⟩
  · intro N hN
    exact hN.2

/-- An empty blue graph is contained in the zero-vertex host. -/
private theorem palomarRamsey_empty {p : ℕ} (G : SimpleGraph (Fin p))
    (H : SimpleGraph (Fin 0)) : SimpleGraph.graphRamsey G H = 0 := by
  have hzero : 0 ∈ {N : ℕ | ∀ red : SimpleGraph (Fin N),
      G.IsContained red ∨ H.IsContained redᶜ} := by
    intro red
    exact Or.inr ⟨⟨⟨Fin.elim0, fun {v w} _ => Fin.elim0 v⟩,
      fun {v w} _ => Fin.elim0 v⟩⟩
  exact Nat.eq_zero_of_le_zero (Nat.sInf_le hzero)

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro hTarget
  apply Erdos566.erdos_566
  intro p G hSparse
  obtain ⟨C, hC, hBound⟩ := hTarget p G hSparse
  refine ⟨C, hC, ?_⟩
  intro n H instAdj hDegree
  by_cases hn : n = 0
  · subst n
    rw [palomarRamsey_empty, Nat.cast_zero]
    exact mul_nonneg hC.le (Nat.cast_nonneg _)
  · have hAdj (v : Fin n) : ∃ w : Fin n, H.Adj v w :=
      (H.degree_pos_iff_exists_adj v).mp (hDegree v)
    exact (Nat.cast_le.mpr (palomarRamsey_le_positiveRamsey G H)).trans
      (hBound n H (Nat.pos_of_ne_zero hn) hAdj)
