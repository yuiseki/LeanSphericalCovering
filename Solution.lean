module

public import LeanSphericalCovering

@[expose] public section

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
  exact Geodesy.Spherical.leaps_sphericalCovering_radicalLower_nine_43_97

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
  exact Geodesy.Spherical.leaps_sphericalCovering_radicalLower_eleven_39_25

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
  exact Geodesy.Spherical.leaps_sphericalCovering_radicalLower_thirteen_35_86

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
  exact Geodesy.Spherical.leaps_sphericalCovering_radicalLower_fifteen_33_31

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
  exact Geodesy.Spherical.leaps_sphericalCovering_radicalLower_sixteen_32_23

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
  exact Geodesy.Spherical.leaps_sphericalCovering_radicalLower_seventeen_31_24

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
  exact Geodesy.Spherical.leaps_sphericalCovering_radicalLower_eighteen_30_33


theorem covering19_lower :
    ∀ b : ℝ, ∀ x : Fin 19 → EuclideanSpace ℝ (Fin 3),
      ((∀ i, ‖x i‖ = 1) ∧
        ∀ y : EuclideanSpace ℝ (Fin 3),
          ‖y‖ = 1 →
            ∃ i, InnerProductGeometry.angle (x i) y ≤
              b * Real.pi / 180) →
      ((([(2951, 1)] : List (ℤ × ℕ)).map
        fun t => (t.1 : ℝ) * Real.sqrt t.2).sum /
          ((100 : ℕ) : ℝ)) ≤ b := by
  exact Geodesy.Spherical.leaps_sphericalCovering_radicalLower_nineteen_29_51

theorem covering20_lower :
    ∀ b : ℝ, ∀ x : Fin 20 → EuclideanSpace ℝ (Fin 3),
      ((∀ i, ‖x i‖ = 1) ∧
        ∀ y : EuclideanSpace ℝ (Fin 3),
          ‖y‖ = 1 →
            ∃ i, InnerProductGeometry.angle (x i) y ≤
              b * Real.pi / 180) →
      ((([(2874, 1)] : List (ℤ × ℕ)).map
        fun t => (t.1 : ℝ) * Real.sqrt t.2).sum /
          ((100 : ℕ) : ℝ)) ≤ b := by
  exact Geodesy.Spherical.leaps_sphericalCovering_radicalLower_twenty_28_74

theorem covering21_lower :
    ∀ b : ℝ, ∀ x : Fin 21 → EuclideanSpace ℝ (Fin 3),
      ((∀ i, ‖x i‖ = 1) ∧
        ∀ y : EuclideanSpace ℝ (Fin 3),
          ‖y‖ = 1 →
            ∃ i, InnerProductGeometry.angle (x i) y ≤
              b * Real.pi / 180) →
      ((([(2803, 1)] : List (ℤ × ℕ)).map
        fun t => (t.1 : ℝ) * Real.sqrt t.2).sum /
          ((100 : ℕ) : ℝ)) ≤ b := by
  exact Geodesy.Spherical.leaps_sphericalCovering_radicalLower_twentyone_28_03

theorem covering22_lower :
    ∀ b : ℝ, ∀ x : Fin 22 → EuclideanSpace ℝ (Fin 3),
      ((∀ i, ‖x i‖ = 1) ∧
        ∀ y : EuclideanSpace ℝ (Fin 3),
          ‖y‖ = 1 →
            ∃ i, InnerProductGeometry.angle (x i) y ≤
              b * Real.pi / 180) →
      ((([(2737, 1)] : List (ℤ × ℕ)).map
        fun t => (t.1 : ℝ) * Real.sqrt t.2).sum /
          ((100 : ℕ) : ℝ)) ≤ b := by
  exact Geodesy.Spherical.leaps_sphericalCovering_radicalLower_twentytwo_27_37

theorem covering23_lower :
    ∀ b : ℝ, ∀ x : Fin 23 → EuclideanSpace ℝ (Fin 3),
      ((∀ i, ‖x i‖ = 1) ∧
        ∀ y : EuclideanSpace ℝ (Fin 3),
          ‖y‖ = 1 →
            ∃ i, InnerProductGeometry.angle (x i) y ≤
              b * Real.pi / 180) →
      ((([(2675, 1)] : List (ℤ × ℕ)).map
        fun t => (t.1 : ℝ) * Real.sqrt t.2).sum /
          ((100 : ℕ) : ℝ)) ≤ b := by
  exact Geodesy.Spherical.leaps_sphericalCovering_radicalLower_twentythree_26_75

theorem covering24_lower :
    ∀ b : ℝ, ∀ x : Fin 24 → EuclideanSpace ℝ (Fin 3),
      ((∀ i, ‖x i‖ = 1) ∧
        ∀ y : EuclideanSpace ℝ (Fin 3),
          ‖y‖ = 1 →
            ∃ i, InnerProductGeometry.angle (x i) y ≤
              b * Real.pi / 180) →
      ((([(2617, 1)] : List (ℤ × ℕ)).map
        fun t => (t.1 : ℝ) * Real.sqrt t.2).sum /
          ((100 : ℕ) : ℝ)) ≤ b := by
  exact Geodesy.Spherical.leaps_sphericalCovering_radicalLower_twentyfour_26_17

theorem covering25_lower :
    ∀ b : ℝ, ∀ x : Fin 25 → EuclideanSpace ℝ (Fin 3),
      ((∀ i, ‖x i‖ = 1) ∧
        ∀ y : EuclideanSpace ℝ (Fin 3),
          ‖y‖ = 1 →
            ∃ i, InnerProductGeometry.angle (x i) y ≤
              b * Real.pi / 180) →
      ((([(2563, 1)] : List (ℤ × ℕ)).map
        fun t => (t.1 : ℝ) * Real.sqrt t.2).sum /
          ((100 : ℕ) : ℝ)) ≤ b := by
  exact Geodesy.Spherical.leaps_sphericalCovering_radicalLower_twentyfive_25_63

theorem covering26_lower :
    ∀ b : ℝ, ∀ x : Fin 26 → EuclideanSpace ℝ (Fin 3),
      ((∀ i, ‖x i‖ = 1) ∧
        ∀ y : EuclideanSpace ℝ (Fin 3),
          ‖y‖ = 1 →
            ∃ i, InnerProductGeometry.angle (x i) y ≤
              b * Real.pi / 180) →
      ((([(2511, 1)] : List (ℤ × ℕ)).map
        fun t => (t.1 : ℝ) * Real.sqrt t.2).sum /
          ((100 : ℕ) : ℝ)) ≤ b := by
  exact Geodesy.Spherical.leaps_sphericalCovering_radicalLower_twentysix_25_11

theorem covering27_lower :
    ∀ b : ℝ, ∀ x : Fin 27 → EuclideanSpace ℝ (Fin 3),
      ((∀ i, ‖x i‖ = 1) ∧
        ∀ y : EuclideanSpace ℝ (Fin 3),
          ‖y‖ = 1 →
            ∃ i, InnerProductGeometry.angle (x i) y ≤
              b * Real.pi / 180) →
      ((([(2463, 1)] : List (ℤ × ℕ)).map
        fun t => (t.1 : ℝ) * Real.sqrt t.2).sum /
          ((100 : ℕ) : ℝ)) ≤ b := by
  exact Geodesy.Spherical.leaps_sphericalCovering_radicalLower_twentyseven_24_63

theorem covering28_lower :
    ∀ b : ℝ, ∀ x : Fin 28 → EuclideanSpace ℝ (Fin 3),
      ((∀ i, ‖x i‖ = 1) ∧
        ∀ y : EuclideanSpace ℝ (Fin 3),
          ‖y‖ = 1 →
            ∃ i, InnerProductGeometry.angle (x i) y ≤
              b * Real.pi / 180) →
      ((([(2417, 1)] : List (ℤ × ℕ)).map
        fun t => (t.1 : ℝ) * Real.sqrt t.2).sum /
          ((100 : ℕ) : ℝ)) ≤ b := by
  exact Geodesy.Spherical.leaps_sphericalCovering_radicalLower_twentyeight_24_17

theorem covering29_lower :
    ∀ b : ℝ, ∀ x : Fin 29 → EuclideanSpace ℝ (Fin 3),
      ((∀ i, ‖x i‖ = 1) ∧
        ∀ y : EuclideanSpace ℝ (Fin 3),
          ‖y‖ = 1 →
            ∃ i, InnerProductGeometry.angle (x i) y ≤
              b * Real.pi / 180) →
      ((([(2374, 1)] : List (ℤ × ℕ)).map
        fun t => (t.1 : ℝ) * Real.sqrt t.2).sum /
          ((100 : ℕ) : ℝ)) ≤ b := by
  exact Geodesy.Spherical.leaps_sphericalCovering_radicalLower_twentynine_23_74

theorem covering30_lower :
    ∀ b : ℝ, ∀ x : Fin 30 → EuclideanSpace ℝ (Fin 3),
      ((∀ i, ‖x i‖ = 1) ∧
        ∀ y : EuclideanSpace ℝ (Fin 3),
          ‖y‖ = 1 →
            ∃ i, InnerProductGeometry.angle (x i) y ≤
              b * Real.pi / 180) →
      ((([(2333, 1)] : List (ℤ × ℕ)).map
        fun t => (t.1 : ℝ) * Real.sqrt t.2).sum /
          ((100 : ℕ) : ℝ)) ≤ b := by
  exact Geodesy.Spherical.leaps_sphericalCovering_radicalLower_thirty_23_33

end LeanSphericalCovering
