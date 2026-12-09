import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Matrix.Order
import Mathlib.LinearAlgebra.Matrix.Kronecker

open Matrix
open scoped BigOperators ComplexOrder Kronecker

abbrev SongQubitOperator := Matrix (Fin 2) (Fin 2) ℂ
abbrev SongTwoQubitOperator := Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ
abbrev SongCStarQubitOperator := CStarMatrix (Fin 2) (Fin 2) ℂ

noncomputable def songTraceOutSecond (R : SongTwoQubitOperator) : SongQubitOperator :=
  fun a c => ∑ b : Fin 2, R (a, b) (c, b)

/-- The anticommutator in Eq. (3) of Song et al. -/
noncomputable def songTemporalKernel (R : SongTwoQubitOperator) : SongTwoQubitOperator :=
  let S := (1 : SongTwoQubitOperator).submatrix id Prod.swap
  let A := songTraceOutSecond R ⊗ₖ ((1 / 2 : ℂ) • (1 : SongQubitOperator))
  A * S + S * A

/-- The identity acts on the first factor. The channel acts on each second-factor block. -/
noncomputable def songTemporalForward (R : SongTwoQubitOperator) : Prop :=
  ∃ E : CompletelyPositiveMap SongCStarQubitOperator SongCStarQubitOperator,
    (∀ M : SongCStarQubitOperator, Matrix.trace (E M) = Matrix.trace M) ∧
      R = Matrix.of (fun p q =>
        (CStarMatrix.ofMatrix.symm (E (CStarMatrix.ofMatrix
          (Matrix.of fun b d => songTemporalKernel R (p.1, b) (q.1, d))))) p.2 q.2)

noncomputable def songAtemporal (R : SongTwoQubitOperator) : Prop :=
  ¬ songTemporalForward R ∧ ¬ songTemporalForward (R.submatrix Prod.swap Prod.swap)

def songBinaryProjective {n : ℕ} (P : Fin n → Bool → SongQubitOperator) : Prop :=
  (∀ x b, IsStarProjection (P x b)) ∧ ∀ x, P x false + P x true = 1

/-- Alice's unnormalized conditional states for Bob's measurements. -/
noncomputable def songAssemblage {n : ℕ} (R : SongTwoQubitOperator)
    (P : Fin n → Bool → SongQubitOperator) : Fin n → Bool → SongQubitOperator :=
  fun x b => songTraceOutSecond ((1 ⊗ₖ P x b) * R)

/-- Local hidden states indexed by deterministic responses to all settings. -/
def songHasLHS {n : ℕ} (σ : Fin n → Bool → SongQubitOperator) : Prop :=
  ∃ H : (Fin n → Bool) → SongQubitOperator,
    (∀ response, (H response).PosSemidef) ∧
      ∀ x b, (∑ response, if response x = b then H response else 0) = σ x b

noncomputable def songSteerableBA (R : SongTwoQubitOperator) : Prop :=
  ∃ n : ℕ, ∃ P : Fin n → Bool → SongQubitOperator,
    songBinaryProjective P ∧ ¬ songHasLHS (songAssemblage R P)

/-- Song et al., Discussion, p. 5, the two-qubit steering implication. -/
noncomputable def wishpool_target_prop : Prop :=
  ∀ R : SongTwoQubitOperator,
    (R.PosSemidef ∧ R.trace = 1) →
    (songSteerableBA R ∨ songSteerableBA (R.submatrix Prod.swap Prod.swap)) →
    songAtemporal R
