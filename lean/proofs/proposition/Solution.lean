-- trureturing-ref: e1232e1d7d19b06c360ba2a2ced25cdf56be908e
import Target
import D5.S3.Quantum.Entanglement.SteeringEllipsoidCHSH

open scoped ComplexOrder

open D5.S3.Quantum.Entanglement.SteeringEllipsoidCHSH (chsh chshValues bell claim result sigma_succ)
open D5.S3.Quantum.Entanglement.SteeringEllipsoidFullyEntangledFraction (pauli centre vlen blochA blochB corr)
open D5.S3.QuantumChannels.PauliThreeWeightBayesianInverseUniqueness (spin)

private theorem chshCentrePauli_eq (i : Fin 3) : chshCentrePauli i = pauli i := by
  fin_cases i <;> rfl

private theorem chshCentreSpin_eq (v : ChshCentreDirection) : chshCentreSpin v = spin v := by
  simp only [chshCentreSpin, spin, sigma_succ, chshCentrePauli_eq]

private theorem chshCentreLength_eq (v : ChshCentreDirection) : chshCentreLength v = vlen v := rfl

private theorem chshCentreVector_eq (ρ : ChshCentreTwoQubit) : chshCentreVector ρ = centre ρ := by
  have hBlochA : chshCentreBlochA ρ = blochA ρ := by
    funext i
    simp only [chshCentreBlochA, blochA, chshCentrePauli_eq]
  have hBlochB : chshCentreBlochB ρ = blochB ρ := by
    funext j
    simp only [chshCentreBlochB, blochB, chshCentrePauli_eq]
  by_cases h : vlen (blochB ρ) = 1 <;>
    simp only [chshCentreVector, centre, chshCentreLength_eq, hBlochB, hBlochA, h,
      ite_true, ite_false, chshCentreCorrelation, corr, chshCentrePauli_eq]

private theorem chshCentreBeta_eq (ρ : ChshCentreTwoQubit) : chshCentreBeta ρ = chsh ρ := by
  simp only [chshCentreBeta, chsh, chshValues, chshCentreLength_eq, chshCentreBell, bell,
    chshCentreSpin_eq]

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, chshCentreLength_eq, chshCentreVector_eq, chshCentreBeta_eq,
    chshCentreBound, D5.S3.Quantum.Entanglement.SteeringEllipsoidCHSH.bound, claim] using result
