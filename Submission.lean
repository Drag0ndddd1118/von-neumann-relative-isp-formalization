import VonNeumannRelativeISP

namespace Submission

/-- Universal assertion of the invariant subspace problem relative to a von Neumann algebra
(MathDB `r3e90839de5a`). -/
abbrev UniversalRelativeISP : Prop :=
  ∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    [CompleteSpace H] [TopologicalSpace.SeparableSpace H],
    ¬FiniteDimensional ℂ H →
    ∀ T : H →L[ℂ] H, (∀ c : ℂ, T ≠ c • (1 : H →L[ℂ] H)) →
      ∃ p ∈ VonNeumannRelativeISP.generatedVonNeumannAlgebra T,
        IsStarProjection p ∧ p ≠ 0 ∧ p ≠ 1 ∧ T * p = p * T * p

/-- Machine-checked refutation of the universal von Neumann-algebra-relative invariant subspace assertion. -/
theorem solution : ¬UniversalRelativeISP :=
  VonNeumannRelativeISP.not_universal_relative_isp

end Submission
