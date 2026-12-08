import Mathlib.Analysis.Matrix.Order
import Mathlib.LinearAlgebra.Matrix.Kronecker

open scoped BigOperators ComplexOrder Kronecker

abbrev ChshCentreQubit := Matrix (Fin 2) (Fin 2) ℂ
abbrev ChshCentreTwoQubit := Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ
abbrev ChshCentreDirection := Fin 3 → ℝ

/-- The Pauli matrices in the order X, Y, Z, with Y = iXZ. -/
noncomputable def chshCentrePauli : Fin 3 → ChshCentreQubit :=
  let X : ChshCentreQubit := !![0, 1; 1, 0]
  let Z : ChshCentreQubit := !![1, 0; 0, -1]
  ![X, Complex.I • (X * Z), Z]

noncomputable def chshCentreLength (v : ChshCentreDirection) : ℝ :=
  Real.sqrt (∑ i, v i ^ 2)

/-- Alice's Bloch vector, Bob's Bloch vector, and the correlation matrix entries. -/
noncomputable def chshCentreBlochA (ρ : ChshCentreTwoQubit) (i : Fin 3) : ℝ :=
  (Matrix.trace (ρ * (chshCentrePauli i ⊗ₖ (1 : ChshCentreQubit)))).re

noncomputable def chshCentreBlochB (ρ : ChshCentreTwoQubit) (j : Fin 3) : ℝ :=
  (Matrix.trace (ρ * ((1 : ChshCentreQubit) ⊗ₖ chshCentrePauli j))).re

noncomputable def chshCentreCorrelation (ρ : ChshCentreTwoQubit) (i j : Fin 3) : ℝ :=
  (Matrix.trace (ρ * (chshCentrePauli i ⊗ₖ chshCentrePauli j))).re

open Classical in
/-- Alice's steering ellipsoid is a point when Bob's marginal is pure. -/
noncomputable def chshCentreVector (ρ : ChshCentreTwoQubit) : ChshCentreDirection :=
  if chshCentreLength (chshCentreBlochB ρ) = 1 then chshCentreBlochA ρ
  else fun i =>
    (chshCentreBlochA ρ i - ∑ j, chshCentreCorrelation ρ i j * chshCentreBlochB ρ j) /
      (1 - chshCentreLength (chshCentreBlochB ρ) ^ 2)

noncomputable def chshCentreSpin (v : ChshCentreDirection) : ChshCentreQubit :=
  ∑ i, (v i : ℂ) • chshCentrePauli i

noncomputable def chshCentreBell (a a' b b' : ChshCentreDirection) : ChshCentreTwoQubit :=
  chshCentreSpin a ⊗ₖ chshCentreSpin (b + b') +
    chshCentreSpin a' ⊗ₖ chshCentreSpin (b - b')

/-- The absolute CHSH expectation optimized over all four unit directions. -/
noncomputable def chshCentreBeta (ρ : ChshCentreTwoQubit) : ℝ :=
  sSup {r : ℝ | ∃ a a' b b' : ChshCentreDirection,
    chshCentreLength a = 1 ∧ chshCentreLength a' = 1 ∧
      chshCentreLength b = 1 ∧ chshCentreLength b' = 1 ∧
      r = ‖Matrix.trace (ρ * chshCentreBell a a' b b')‖}

noncomputable def chshCentreBound (t : ℝ) : ℝ :=
  max (2 * Real.sqrt (2 * (1 - t))) 2

/-- Milne–Jennings–Jevtic–Rudolph, Conjecture 1, including sharpness at each centre length. -/
def wishpool_target_prop : Prop :=
  (∀ ρ : ChshCentreTwoQubit, ρ.PosSemidef → Matrix.trace ρ = 1 →
    chshCentreBeta ρ ≤ chshCentreBound (chshCentreLength (chshCentreVector ρ))) ∧
  (∀ t : ℝ, 0 ≤ t → t ≤ 1 → ∀ ε : ℝ, 0 < ε →
    ∃ ρ : ChshCentreTwoQubit, ρ.PosSemidef ∧ Matrix.trace ρ = 1 ∧
      chshCentreLength (chshCentreVector ρ) = t ∧
      chshCentreBound t - ε < chshCentreBeta ρ)
