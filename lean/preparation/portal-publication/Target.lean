import Mathlib

/-- The red graph gives the red edges of the coloring. Its complement gives the blue edges. -/
noncomputable def erdos1182TriangleRamsey {n : ℕ} (G : SimpleGraph (Fin n)) : ℕ :=
  sInf {order : ℕ | ∀ red : SimpleGraph (Fin order),
    (⊤ : SimpleGraph (Fin 3)).IsContained red ∨ G.IsContained redᶜ}

/-- The triangle-versus-graph Ramsey number attains the connected-graph lower bound. -/
def erdos1182TriangleGood {n : ℕ} (G : SimpleGraph (Fin n)) : Prop :=
  erdos1182TriangleRamsey G = 2 * n - 1

/-- The greatest feasible edge budget for which every connected graph is triangle-good. -/
noncomputable def erdos1182AllGraphsThreshold (n : ℕ) : ℕ :=
  sSup {q : ℕ | q ≤ n.choose 2 ∧
    ∀ G : SimpleGraph (Fin n), G.Connected → G.edgeSet.ncard ≤ q → erdos1182TriangleGood G}

/-- Two different classes are joined exactly when they are adjacent on the five-cycle. -/
def erdos1182FiveCycleAdjacent (i j : Fin 5) : Prop :=
  (i.val + 1) % 5 = j.val ∨ (j.val + 1) % 5 = i.val

def wishpool_target_prop : Prop :=
  ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
    let order := 2 * n - 1
    let classCapacity := (order + 4) / 5
    ∃ label : Fin order → Fin 5,
      (∀ i : Fin 5, ({x : Fin order | label x = i} : Set (Fin order)).ncard ≤ classCapacity) ∧
      ∃ G : SimpleGraph (Fin n), G.Connected ∧
        G.edgeSet.ncard = erdos1182AllGraphsThreshold n + 1 ∧
        ¬ ∃ embed : Fin n ↪ Fin order, ∀ u v : Fin n, G.Adj u v →
          ¬ erdos1182FiveCycleAdjacent (label (embed u)) (label (embed v))
