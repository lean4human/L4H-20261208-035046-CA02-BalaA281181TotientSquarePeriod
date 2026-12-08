import Mathlib.Data.Nat.Totient
import Mathlib.RingTheory.PowerSeries.Log

/-- Peter Bala's February 16, 2026 conjecture for the integer EGF
coefficients of OEIS A281181. The primitive vanishes at zero. -/
def wishpool_target_prop : Prop :=
  ∃ (H C : PowerSeries ℚ),
    PowerSeries.constantCoeff H = 0 ∧
    PowerSeries.derivative H = C ^ 3 ∧
    C = PowerSeries.C (1 / 2 : ℚ) *
      ((PowerSeries.exp ℚ).subst H + (PowerSeries.exp ℚ).subst (-H)) ∧
    ∃ a : ℕ → ℤ,
      (∀ n : ℕ, (a n : ℚ) =
        ((2 * n).factorial : ℚ) * PowerSeries.coeff (2 * n) C) ∧
      ∀ k : ℕ, 1 ≤ k → ∃ N : ℕ,
        ∀ n : ℕ, N ≤ n →
          Int.ModEq (k : ℤ) (a (n + (Nat.totient k) ^ 2)) (a n)
