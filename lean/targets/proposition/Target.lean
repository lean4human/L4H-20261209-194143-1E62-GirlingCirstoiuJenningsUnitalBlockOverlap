import Mathlib

open scoped BigOperators ComplexConjugate ComplexOrder Matrix MatrixOrder

abbrev GirlingCirstoiuJennings.MatrixMap (d : ℕ) :=
  Matrix (Fin d) (Fin d) ℂ →ₗ[ℂ] Matrix (Fin d) (Fin d) ℂ

/-- The map Φ ⊗ id on matrices indexed by the system and an ancilla. -/
noncomputable def GirlingCirstoiuJennings.amplify {d : ℕ}
    (Φ : GirlingCirstoiuJennings.MatrixMap d) (n : ℕ) :
    Matrix (Fin d × Fin n) (Fin d × Fin n) ℂ →ₗ[ℂ]
      Matrix (Fin d × Fin n) (Fin d × Fin n) ℂ :=
  let tensorBasis := Module.Basis.tensorProduct
    (Matrix.stdBasis ℂ (Fin d) (Fin d)) (Matrix.stdBasis ℂ (Fin n) (Fin n))
  let tensorMatrix := LinearMap.toMatrix tensorBasis tensorBasis
    (TensorProduct.map Φ (LinearMap.id : GirlingCirstoiuJennings.MatrixMap n))
  let reorder := Equiv.prodProdProdComm (Fin d) (Fin d) (Fin n) (Fin n)
  Matrix.toLin (Matrix.stdBasis ℂ (Fin d × Fin n) (Fin d × Fin n))
    (Matrix.stdBasis ℂ (Fin d × Fin n) (Fin d × Fin n))
    (Matrix.reindex reorder reorder tensorMatrix)

def GirlingCirstoiuJennings.IsCPTP {d : ℕ}
    (Φ : GirlingCirstoiuJennings.MatrixMap d) : Prop :=
  (∀ (n : ℕ) ⦃A : Matrix (Fin d × Fin n) (Fin d × Fin n) ℂ⦄,
    A.PosSemidef → (GirlingCirstoiuJennings.amplify Φ n A).PosSemidef) ∧
  (∀ A, (Φ A).trace = A.trace)

def GirlingCirstoiuJennings.IsLiouvilleBasis {d : ℕ}
    (X : Fin (d ^ 2) → Matrix (Fin d) (Fin d) ℂ) (h0 : 0 < d ^ 2) : Prop :=
  (∀ μ ν, ((X μ)ᴴ * X ν).trace = if μ = ν then 1 else 0) ∧
    X ⟨0, h0⟩ = ((Real.sqrt d)⁻¹ : ℂ) • 1

noncomputable def GirlingCirstoiuJennings.unitalBlockEntry {d : ℕ}
    (Φ : GirlingCirstoiuJennings.MatrixMap d)
    (X : Fin (d ^ 2) → Matrix (Fin d) (Fin d) ℂ) (i j : Fin (d ^ 2)) : ℂ :=
  ((X i)ᴴ * Φ (X j)).trace

noncomputable def GirlingCirstoiuJennings.overlap {d : ℕ}
    (Φ Ψ : GirlingCirstoiuJennings.MatrixMap d)
    (X : Fin (d ^ 2) → Matrix (Fin d) (Fin d) ℂ) : ℂ :=
  ∑ i : Fin (d ^ 2), ∑ j : Fin (d ^ 2),
    if i.val ≠ 0 ∧ j.val ≠ 0 then
      star (GirlingCirstoiuJennings.unitalBlockEntry Φ X i j) *
        GirlingCirstoiuJennings.unitalBlockEntry Ψ X i j
    else 0

def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) (h0 : 0 < d ^ 2) (Φ Ψ : GirlingCirstoiuJennings.MatrixMap d)
    (X : Fin (d ^ 2) → Matrix (Fin d) (Fin d) ℂ),
    GirlingCirstoiuJennings.IsCPTP Φ → GirlingCirstoiuJennings.IsCPTP Ψ →
      GirlingCirstoiuJennings.IsLiouvilleBasis X h0 →
        -1 ≤ (GirlingCirstoiuJennings.overlap Φ Ψ X).re
