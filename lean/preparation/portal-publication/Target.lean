import Mathlib

open SimpleGraph

universe u

def wishpool_target_prop : Prop :=
  ∀ (k : ℕ) (a : Fin k → ℕ), 0 < k → (∀ i, 0 < a i) →
    (∃ i j, a i ≠ a j) →
    let N := k * Finset.univ.sup a
    Nat.card (ZMod N) = N ∧
    (∃ S : Set (ZMod N), 0 ∉ S ∧ (∀ s ∈ S, -s ∈ S) ∧
      Nonempty (completeMultipartiteGraph (fun i => Fin (a i)) ↪g addCayley S)) ∧
    (∀ (A : Type u) [Fintype A] [AddCommGroup A] (S : Set A),
      0 ∉ S → (∀ s ∈ S, -s ∈ S) →
      (completeMultipartiteGraph (fun i => Fin (a i)) ↪g addCayley S) →
      N ≤ Fintype.card A)
