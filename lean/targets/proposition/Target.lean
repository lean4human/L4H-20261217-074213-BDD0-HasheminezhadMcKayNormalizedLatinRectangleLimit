import Mathlib

open Filter
open scoped Topology

/-- Labelled rectangles as ordered rows of permutations, with injective columns. -/
noncomputable def HasheminezhadMcKay.latinRectangleCount (n k : ℕ) : ℕ :=
  Nat.card { rows : Fin k → Equiv.Perm (Fin n) //
    ∀ column : Fin n, Function.Injective (fun row : Fin k => rows row column) }

/-- The comparison factor from Conjecture 1.2 specialized to Latin rectangles. -/
noncomputable def HasheminezhadMcKay.rectangleNormalizer (n k : ℕ) : ℝ :=
  let missingRows := n - k
  let nFactorial : ℝ := n.factorial
  nFactorial ^ k *
    (nFactorial / (missingRows.factorial : ℝ)) ^ (2 * n) *
    (((missingRows * n).factorial : ℝ) / ((n * n).factorial : ℝ)) *
    Real.rpow (1 - 1 / (n : ℝ)) ((k : ℝ) * ((n : ℝ) - 1) / 2)

def wishpool_target_prop : Prop :=
  ∀ x : ℝ, 0 ≤ x → x ≤ 1 →
    Tendsto
      (fun offset : ℕ =>
        let n := offset + 2
        let k := ⌊x * ((n : ℝ) - 1)⌋₊
        (HasheminezhadMcKay.latinRectangleCount n k : ℝ) /
          HasheminezhadMcKay.rectangleNormalizer n k)
      atTop (𝓝 (Real.exp (x / 12)))
