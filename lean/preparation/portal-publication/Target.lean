import Mathlib.FieldTheory.Finite.Basic

open scoped BigOperators

def wishpool_target_prop : Prop :=
  ∀ a m : ℕ, 0 < a → m.Prime → Nat.Coprime a m →
    Even (orderOf (a : ZMod m)) →
      (∑ i ∈ Finset.Icc 1 (orderOf (a : ZMod m)), (2 * a ^ i + m) % (2 * m)) =
        m * orderOf (a : ZMod m)
