import Mathlib.Analysis.Normed.Operator.BanachSteinhaus

namespace Resonance

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- If the operator norms are unbounded, one fixed input witnesses unbounded outputs. -/
theorem exists_unbounded_orbit (T : ℕ → E →L[ℝ] F)
    (unbounded : ∀ M : ℝ, ∃ n, M < ‖T n‖) :
    ∃ x : E, ∀ M : ℝ, ∃ n, M < ‖T n x‖ := by
  -- Negating the conclusion provides a bound for each individual input.
  by_contra! pointwise
  obtain ⟨bound, uniform⟩ := banach_steinhaus pointwise
  obtain ⟨n, exceeds⟩ := unbounded bound
  exact (not_lt_of_ge (uniform n)) exceeds

end Resonance
