import Mathlib.Combinatorics.SimpleGraph.Hasse
import Mathlib.Combinatorics.SimpleGraph.LapMatrix
import Mathlib.Combinatorics.SimpleGraph.Prod

/-- The Cartesian edges and the edges that move along both factors. -/
def GaoLi62.strongProduct {V W : Type*} (G : SimpleGraph V) (H : SimpleGraph W) :
    SimpleGraph (V × W) where
  Adj x y := (G.boxProd H).Adj x y ∨ (G.Adj x.1 y.1 ∧ H.Adj x.2 y.2)
  symm.symm x y h := by
    rcases h with h | h
    · exact Or.inl h.symm
    · exact Or.inr ⟨h.1.symm, h.2.symm⟩
  loopless.irrefl x h := by
    rcases h with h | h
    · exact (G.boxProd H).loopless.irrefl _ h
    · exact G.loopless.irrefl _ h.1

instance {V W : Type*} [DecidableEq V] [DecidableEq W]
    (G : SimpleGraph V) (H : SimpleGraph W) [DecidableRel G.Adj] [DecidableRel H.Adj] :
    DecidableRel (GaoLi62.strongProduct G H).Adj := by
  intro x y
  change Decidable (((G.Adj x.1 y.1 ∧ x.2 = y.2) ∨
    (H.Adj x.2 y.2 ∧ x.1 = y.1)) ∨ (G.Adj x.1 y.1 ∧ H.Adj x.2 y.2))
  infer_instance

abbrev GaoLi62.grid (i j : ℕ) : SimpleGraph (Fin i × Fin j) :=
  GaoLi62.strongProduct (SimpleGraph.pathGraph i) (SimpleGraph.pathGraph j)

/-- The maximal stable vector has zero class in the integer sandpile group at each sink. -/
def GaoLi62.completeMaximalIdentity (i j : ℕ) : Prop :=
  ∀ s : Fin i × Fin j,
    (fun v : {v : Fin i × Fin j // v ≠ s} => ((GaoLi62.grid i j).degree v.val : ℤ) - 1) ∈
      LinearMap.range (((GaoLi62.grid i j).lapMatrix ℤ).submatrix
        (fun v : {v : Fin i × Fin j // v ≠ s} => v.val)
        (fun v : {v : Fin i × Fin j // v ≠ s} => v.val)).mulVecLin

/-- Gao and Li, Conjecture 6.2, arXiv:2008.10079v1. -/
def wishpool_target_prop : Prop :=
  ∀ i j : ℕ, 2 ≤ i → i ≤ j →
    (GaoLi62.completeMaximalIdentity i j ↔ i = 2 ∧ (j = 2 ∨ j % 3 = 1))
