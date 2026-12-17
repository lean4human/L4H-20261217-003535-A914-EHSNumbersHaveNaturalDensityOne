import Mathlib

def wishpool_target_prop : Prop :=
  Filter.Tendsto
    (fun x : ℕ =>
      (({m : ℕ | 1 ≤ m ∧ m ≤ x ∧
          ∃ p : ℕ, Nat.Prime p ∧ ¬ Nat.ModEq m p 1 ∧
            p ∣ Nat.factorial m + 1} : Set ℕ).ncard : ℝ) / (x : ℝ))
    Filter.atTop (nhds 1)
