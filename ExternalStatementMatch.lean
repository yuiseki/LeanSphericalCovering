module

public import Challenge
public import Mathlib.Analysis.SpecialFunctions.Sqrt

@[expose] public section

/- Snapshot of the relevant definitions from Leaps in Bounds commit
   8fbae472d77af02336086ca81633a93d7463b696. This file checks that each
   Challenge proposition is definitionally equal to RadicalLowerBound. -/
namespace LeapsInBounds

noncomputable def radical (terms : List (ℤ × ℕ)) (d : ℕ) : ℝ :=
  (terms.map fun t => (t.1 : ℝ) * Real.sqrt t.2).sum / d

namespace SphericalCovering

abbrev Space := EuclideanSpace ℝ (Fin 3)

def Covers {n : ℕ} (a : ℝ) (x : Fin n → Space) : Prop :=
  (∀ i, ‖x i‖ = 1) ∧
    ∀ y : Space, ‖y‖ = 1 → ∃ i, InnerProductGeometry.angle (x i) y ≤ a * Real.pi / 180

def LowerBound (n : ℕ) (a : ℝ) : Prop :=
  ∀ b, ∀ x : Fin n → Space, Covers b x → a ≤ b

def RadicalLowerBound (n : ℕ) (terms : List (ℤ × ℕ)) (d : ℕ) : Prop :=
  LowerBound n (LeapsInBounds.radical terms d)

end SphericalCovering
end LeapsInBounds

namespace LeanSphericalCovering

def unfoldedBound (n : ℕ) (terms : List (ℤ × ℕ)) : Prop :=
  ∀ b : ℝ, ∀ x : Fin n → EuclideanSpace ℝ (Fin 3),
    ((∀ i, ‖x i‖ = 1) ∧
      ∀ y : EuclideanSpace ℝ (Fin 3), ‖y‖ = 1 →
        ∃ i, InnerProductGeometry.angle (x i) y ≤ b * Real.pi / 180) →
    ((terms.map fun t => (t.1 : ℝ) * Real.sqrt t.2).sum / (100 : ℝ)) ≤ b

theorem covering9_lower_matches_external :
    unfoldedBound 9 [(4397, 1)] ↔ LeapsInBounds.SphericalCovering.RadicalLowerBound 9 [(4397, 1)] 100 := Iff.rfl

theorem covering11_lower_matches_external :
    unfoldedBound 11 [(3925, 1)] ↔ LeapsInBounds.SphericalCovering.RadicalLowerBound 11 [(3925, 1)] 100 := Iff.rfl

theorem covering13_lower_matches_external :
    unfoldedBound 13 [(3586, 1)] ↔ LeapsInBounds.SphericalCovering.RadicalLowerBound 13 [(3586, 1)] 100 := Iff.rfl

theorem covering15_lower_matches_external :
    unfoldedBound 15 [(3331, 1)] ↔ LeapsInBounds.SphericalCovering.RadicalLowerBound 15 [(3331, 1)] 100 := Iff.rfl
theorem covering16_lower_matches_external :
    unfoldedBound 16 [(3223, 1)] ↔ LeapsInBounds.SphericalCovering.RadicalLowerBound 16 [(3223, 1)] 100 := Iff.rfl
theorem covering17_lower_matches_external :
    unfoldedBound 17 [(3124, 1)] ↔ LeapsInBounds.SphericalCovering.RadicalLowerBound 17 [(3124, 1)] 100 := Iff.rfl
theorem covering18_lower_matches_external :
    unfoldedBound 18 [(3033, 1)] ↔ LeapsInBounds.SphericalCovering.RadicalLowerBound 18 [(3033, 1)] 100 := Iff.rfl

end LeanSphericalCovering
