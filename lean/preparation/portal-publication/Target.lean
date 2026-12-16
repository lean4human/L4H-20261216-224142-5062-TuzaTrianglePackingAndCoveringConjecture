import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V),
    let isTriangle : Finset (Sym2 V) → Prop :=
      fun T =>
        ∃ u v w : V, G.Adj u v ∧ G.Adj v w ∧ G.Adj w u ∧
          T = {Sym2.mk (u, v), Sym2.mk (v, w), Sym2.mk (w, u)}
    let isPacking : Finset (Finset (Sym2 V)) → Prop :=
      fun P =>
        (∀ T ∈ P, isTriangle T) ∧
        (∀ A ∈ P, ∀ B ∈ P, A ≠ B → Disjoint A B)
    ∀ k : ℕ,
      (∀ P, isPacking P → P.card ≤ k) →
      ∃ D : Finset (Sym2 V),
        (∀ e ∈ D, e ∈ G.edgeSet) ∧
        D.card ≤ 2 * k ∧
        (∀ T, isTriangle T → ∃ e ∈ T, e ∈ D)
