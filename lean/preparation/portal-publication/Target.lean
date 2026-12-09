import Mathlib.Analysis.SpecialFunctions.Trigonometric.Chebyshev.RootsExtrema
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.Matrix.Order

open scoped Matrix.Norms.L2Operator MatrixOrder ComplexOrder
open MeasureTheory

def HerreraFunctionApproximation.IsAdmissible (g : ℝ → ℝ) : Prop :=
  ContDiff ℝ 1 g ∧ ∃ μ : Measure ℝ, IsFiniteMeasure μ ∧
    ∀ x : ℝ, ((deriv g x : ℝ) : ℂ) =
      ∫ t, Complex.exp (-(↑t * ↑x) * Complex.I) ∂μ

noncomputable def HerreraFunctionApproximation.cost (f g : ℝ → ℝ) (c : ℝ) : ℝ :=
  (⨆ x : Set.Ici (0 : ℝ), f x - g x) -
    (⨅ x : Set.Ici (0 : ℝ), f x - g x) + c * deriv g 0

noncomputable def HerreraFunctionApproximation.finiteCosts (f : ℝ → ℝ) (c : ℝ) : Set ℝ :=
  {J | ∃ g, HerreraFunctionApproximation.IsAdmissible g ∧
    BddAbove (Set.range fun x : Set.Ici (0 : ℝ) => f x - g x) ∧
    BddBelow (Set.range fun x : Set.Ici (0 : ℝ) => f x - g x) ∧
    J = HerreraFunctionApproximation.cost f g c}

def HerreraFunctionApproximation.OperatorMonotoneOn (f : ℝ → ℝ) : Prop :=
  ∀ (n : ℕ) (A B : Matrix (Fin n) (Fin n) ℂ),
    A.PosSemidef → B.PosSemidef → A ≤ B → cfc f A ≤ cfc f B

/-- Herrera's Conjecture 1.10 with the error from Eq. (28).
Existence of a finite cost makes the real infimum express the finite upper bound. -/
def wishpool_target_prop : Prop :=
  ∀ f : ℝ → ℝ,
    (∀ x, 0 ≤ x → 0 ≤ f x) →
    HerreraFunctionApproximation.OperatorMonotoneOn f →
    ∀ c : ℝ, 0 < c →
      (HerreraFunctionApproximation.finiteCosts f c).Nonempty ∧
      sInf (HerreraFunctionApproximation.finiteCosts f c) ≤ f c
