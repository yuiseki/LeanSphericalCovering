module

public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Geometry.Euclidean.Angle.Unoriented.Basic
public import Mathlib.Analysis.SpecialFunctions.Sqrt

@[expose] public section

/-! Unconditional spherical covering lower bounds, with the definitions in
Leaps in Bounds unfolded to Mathlib's Euclidean-space and angle definitions. -/
namespace LeanSphericalCovering

theorem covering9_lower :
    ∀ b : ℝ, ∀ x : Fin 9 → EuclideanSpace ℝ (Fin 3),
      ((∀ i, ‖x i‖ = 1) ∧
        ∀ y : EuclideanSpace ℝ (Fin 3),
          ‖y‖ = 1 →
            ∃ i, InnerProductGeometry.angle (x i) y ≤
              b * Real.pi / 180) →
      ((([(4397, 1)] : List (ℤ × ℕ)).map
        fun t => (t.1 : ℝ) * Real.sqrt t.2).sum /
          ((100 : ℕ) : ℝ)) ≤ b := by
  sorry

theorem covering11_lower :
    ∀ b : ℝ, ∀ x : Fin 11 → EuclideanSpace ℝ (Fin 3),
      ((∀ i, ‖x i‖ = 1) ∧
        ∀ y : EuclideanSpace ℝ (Fin 3),
          ‖y‖ = 1 →
            ∃ i, InnerProductGeometry.angle (x i) y ≤
              b * Real.pi / 180) →
      ((([(3925, 1)] : List (ℤ × ℕ)).map
        fun t => (t.1 : ℝ) * Real.sqrt t.2).sum /
          ((100 : ℕ) : ℝ)) ≤ b := by
  sorry

theorem covering13_lower :
    ∀ b : ℝ, ∀ x : Fin 13 → EuclideanSpace ℝ (Fin 3),
      ((∀ i, ‖x i‖ = 1) ∧
        ∀ y : EuclideanSpace ℝ (Fin 3),
          ‖y‖ = 1 →
            ∃ i, InnerProductGeometry.angle (x i) y ≤
              b * Real.pi / 180) →
      ((([(3586, 1)] : List (ℤ × ℕ)).map
        fun t => (t.1 : ℝ) * Real.sqrt t.2).sum /
          ((100 : ℕ) : ℝ)) ≤ b := by
  sorry

theorem covering15_lower :
    ∀ b : ℝ, ∀ x : Fin 15 → EuclideanSpace ℝ (Fin 3),
      ((∀ i, ‖x i‖ = 1) ∧
        ∀ y : EuclideanSpace ℝ (Fin 3),
          ‖y‖ = 1 →
            ∃ i, InnerProductGeometry.angle (x i) y ≤
              b * Real.pi / 180) →
      ((([(3331, 1)] : List (ℤ × ℕ)).map
        fun t => (t.1 : ℝ) * Real.sqrt t.2).sum /
          ((100 : ℕ) : ℝ)) ≤ b := by
  sorry

theorem covering16_lower :
    ∀ b : ℝ, ∀ x : Fin 16 → EuclideanSpace ℝ (Fin 3),
      ((∀ i, ‖x i‖ = 1) ∧
        ∀ y : EuclideanSpace ℝ (Fin 3),
          ‖y‖ = 1 →
            ∃ i, InnerProductGeometry.angle (x i) y ≤
              b * Real.pi / 180) →
      ((([(3223, 1)] : List (ℤ × ℕ)).map
        fun t => (t.1 : ℝ) * Real.sqrt t.2).sum /
          ((100 : ℕ) : ℝ)) ≤ b := by
  sorry

theorem covering17_lower :
    ∀ b : ℝ, ∀ x : Fin 17 → EuclideanSpace ℝ (Fin 3),
      ((∀ i, ‖x i‖ = 1) ∧
        ∀ y : EuclideanSpace ℝ (Fin 3),
          ‖y‖ = 1 →
            ∃ i, InnerProductGeometry.angle (x i) y ≤
              b * Real.pi / 180) →
      ((([(3124, 1)] : List (ℤ × ℕ)).map
        fun t => (t.1 : ℝ) * Real.sqrt t.2).sum /
          ((100 : ℕ) : ℝ)) ≤ b := by
  sorry

theorem covering18_lower :
    ∀ b : ℝ, ∀ x : Fin 18 → EuclideanSpace ℝ (Fin 3),
      ((∀ i, ‖x i‖ = 1) ∧
        ∀ y : EuclideanSpace ℝ (Fin 3),
          ‖y‖ = 1 →
            ∃ i, InnerProductGeometry.angle (x i) y ≤
              b * Real.pi / 180) →
      ((([(3033, 1)] : List (ℤ × ℕ)).map
        fun t => (t.1 : ℝ) * Real.sqrt t.2).sum /
          ((100 : ℕ) : ℝ)) ≤ b := by
  sorry

end LeanSphericalCovering
