import Mathlib

def wishpool_target_prop : Prop := by
  classical
  let inherent {V : Type} (H : SimpleGraph V) (s t : V) : Prop :=
    ∀ (m : ℕ) (G : SimpleGraph (Fin m)),
      Nonempty (SimpleGraph.Copy H G) →
        ∃ f : SimpleGraph.Copy H G,
          ∀ (x y : Fin m) (hx : x ∉ Set.range f) (hy : y ∉ Set.range f),
            x ≠ y → G.Adj (f s) x → G.Adj (f t) y →
              (G.induce (Set.range f)ᶜ).Reachable ⟨x, hx⟩ ⟨y, hy⟩
  let disjointUnion {V W : Type} (H : SimpleGraph V) (J : SimpleGraph W) :
      SimpleGraph (Sum V W) :=
    SimpleGraph.fromRel fun a b =>
      match a, b with
      | Sum.inl x, Sum.inl y => H.Adj x y
      | Sum.inr x, Sum.inr y => J.Adj x y
      | _, _ => False
  exact ∀ (n k : ℕ) (H : SimpleGraph (Fin n)) (J : SimpleGraph (Fin k)) (s t : Fin n),
    H.degree s ≤ H.degree t →
      inherent (disjointUnion H J) (Sum.inl s) (Sum.inl t) → inherent H s t
