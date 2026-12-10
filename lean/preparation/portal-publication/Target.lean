import Mathlib

open PowerSeries

/-- The series inside the reciprocal cube root in OEIS A193237.
The sum for degree m uses j ≤ m because j(j+1)/2 = m implies this bound. -/
noncomputable def balaA193237Series : PowerSeries ℚ :=
  PowerSeries.mk fun m =>
    ∑ j ∈ Finset.range (m + 1),
      if j * (j + 1) / 2 = m then
        ((2 * j + 1 : ℕ) : ℚ) * 3 ^ j * (-1) ^ (j * (j + 1) / 2)
      else 0

/-- The normalized reciprocal cube root has coefficient one in degree zero. -/
def balaA193237IsGF (A : PowerSeries ℚ) : Prop :=
  constantCoeff A = 1 ∧ A ^ 3 * balaA193237Series = 1

/-- Both congruences in the OEIS A193237 formula, with integral coefficients. -/
def wishpool_target_prop : Prop :=
  (∃ A : PowerSeries ℚ, balaA193237IsGF A) ∧
    ∀ A : PowerSeries ℚ, balaA193237IsGF A →
      ∃ a : ℕ → ℤ,
        (∀ m : ℕ, coeff m A = (a m : ℚ)) ∧
          ∀ n : ℕ, (5 : ℤ) ∣ a (5 * n + 4) ∧ (7 : ℤ) ∣ a (7 * n + 5)
