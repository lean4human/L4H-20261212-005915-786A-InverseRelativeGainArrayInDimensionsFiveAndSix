import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), (n = 5 ∨ n = 6) →
    ∀ (P : Matrix (Fin n) (Fin n) ℝ), P.PosDef →
      let R : Matrix (Fin n) (Fin n) ℝ := fun i j => P i j * (P⁻¹) i j
      let S := R⁻¹
      S.det ≠ 0 ∧
        S.PosDef ∧
        (∀ i j, 0 ≤ S i j) ∧
        (∀ i, Finset.univ.sum (fun j => S i j) = 1) ∧
        (∀ j, Finset.univ.sum (fun i => S i j) = 1)
