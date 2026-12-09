import Mathlib.Data.Real.Basic
import Mathlib.LinearAlgebra.Matrix.Rank

open scoped BigOperators Matrix

def AyyerMallickAnnihilation.bulkMove {L : ℕ} (s : Fin L → Bool) (i j : Fin L) : Fin L → Bool :=
  Function.update (Function.update s i false) j (!s j)

def AyyerMallickAnnihilation.bulkCount (L : ℕ) (s t : Fin L → Bool) : ℕ :=
  ∑ i : Fin L, if h : i.val + 1 < L then
    if s i = true ∧ t = AyyerMallickAnnihilation.bulkMove s i ⟨i.val + 1, h⟩ then 1 else 0
    else 0

def AyyerMallickAnnihilation.leftCount (L : ℕ) (s t : Fin L → Bool) : ℕ :=
  if h : 0 < L then
    if t = Function.update s ⟨0, h⟩ (!s ⟨0, h⟩) then 1 else 0
    else 0

def AyyerMallickAnnihilation.rightCount (L : ℕ) (s t : Fin L → Bool) : ℕ :=
  if h : 0 < L then
    if s ⟨L - 1, by omega⟩ = true ∧
      t = Function.update s ⟨L - 1, by omega⟩ false then 1 else 0
    else 0

noncomputable def AyyerMallickAnnihilation.offRate (L : ℕ) (α β : ℝ) (s t : Fin L → Bool) : ℝ :=
  (AyyerMallickAnnihilation.bulkCount L s t : ℝ) +
    α * AyyerMallickAnnihilation.leftCount L s t + β * AyyerMallickAnnihilation.rightCount L s t

noncomputable def AyyerMallickAnnihilation.genMat (L : ℕ) (α β : ℝ) : Matrix (Fin L → Bool) (Fin L → Bool) ℝ :=
  fun t s =>
    if t = s then
      -(∑ u : (Fin L → Bool), if u ≠ s then AyyerMallickAnnihilation.offRate L α β s u else 0)
    else AyyerMallickAnnihilation.offRate L α β s t

/-- The geometric multiplicity conjecture in §V after Eq. (79), for real scalars. -/
def wishpool_target_prop : Prop := ∀ L : ℕ, 1 ≤ L → ∀ α β : ℝ, 0 < α → 0 < β →
  ∀ μ : ℝ, Module.finrank ℝ
    (LinearMap.ker (Matrix.toLin' (AyyerMallickAnnihilation.genMat L α β - μ • 1))) ≤ 1
