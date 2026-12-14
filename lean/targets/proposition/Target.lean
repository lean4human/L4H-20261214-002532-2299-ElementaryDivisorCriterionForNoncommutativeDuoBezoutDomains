import Mathlib

open scoped BigOperators

abbrev RomanivSixOneDuo.Square (R : Type*) (n : ℕ) := Matrix (Fin n) (Fin n) R

def RomanivSixOneDuo.IsDuo (R : Type*) [Ring R] : Prop :=
  ∀ a x : R, (∃ r : R, x = a * r) ↔ (∃ r : R, x = r * a)

def RomanivSixOneDuo.IsBezout (R : Type*) [Ring R] : Prop :=
  ∀ a b : R, ∃ d : R, ∀ x : R,
    (∃ r s : R, x = a * r + b * s) ↔ (∃ t : R, x = d * t)

def RomanivSixOneDuo.HasElementaryDivisors (R : Type*) [Ring R] : Prop :=
  ∀ (m n : ℕ) (A : Matrix (Fin m) (Fin n) R),
    ∃ (P : (RomanivSixOneDuo.Square R m)ˣ) (Q : (RomanivSixOneDuo.Square R n)ˣ) (d : ℕ → R),
      (P : RomanivSixOneDuo.Square R m) * A * (Q : RomanivSixOneDuo.Square R n) =
        (fun i j => if i.val = j.val then d i.val else 0) ∧
      ∀ i : ℕ, i + 1 < min m n → ∃ c : R, d (i + 1) = d i * c

def RomanivSixOneDuo.IsFull {R : Type*} [Ring R] (A : RomanivSixOneDuo.Square R 2) : Prop :=
  ∃ (n : ℕ) (X Y : Fin n → RomanivSixOneDuo.Square R 2), ∑ i, X i * A * Y i = 1

def RomanivSixOneDuo.IsNonsingular {R : Type*} [Ring R] (A : RomanivSixOneDuo.Square R 2) : Prop :=
  (∀ B : RomanivSixOneDuo.Square R 2, A * B = 0 → B = 0) ∧
  (∀ B : RomanivSixOneDuo.Square R 2, B * A = 0 → B = 0)

def RomanivSixOneDuo.IsNontriviallyClear {R : Type*} [Ring R]
    (A : RomanivSixOneDuo.Square R 2) : Prop :=
  ∃ (B : RomanivSixOneDuo.Square R 2) (V W : (RomanivSixOneDuo.Square R 2)ˣ),
    A = B + (V : RomanivSixOneDuo.Square R 2) ∧ B * (W : RomanivSixOneDuo.Square R 2) * B = B ∧
      B ≠ 0 ∧ ¬ IsUnit B

universe u

def wishpool_target_prop : Prop :=
  ∀ (R : Type u) [Ring R] [Nontrivial R] [NoZeroDivisors R],
    (∃ a b : R, a * b ≠ b * a) →
    RomanivSixOneDuo.IsDuo R →
    RomanivSixOneDuo.IsBezout R →
    (RomanivSixOneDuo.HasElementaryDivisors R ↔
      ∀ A : RomanivSixOneDuo.Square R 2,
        RomanivSixOneDuo.IsFull A → RomanivSixOneDuo.IsNonsingular A →
          RomanivSixOneDuo.IsNontriviallyClear A)
