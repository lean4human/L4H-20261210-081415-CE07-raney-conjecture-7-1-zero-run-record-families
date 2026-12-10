import Mathlib

def raneyZeroRunNumber (k r n : Nat) : Nat :=
  r * Nat.choose (k * n + r) n / (k * n + r)

def raneyIsZeroRun (k r p first last : Nat) : Prop :=
  first ≤ last ∧
    (∀ n : Nat, first ≤ n → n ≤ last → (raneyZeroRunNumber k r n : ZMod p) = 0) ∧
    (first = 0 ∨ (raneyZeroRunNumber k r (first - 1) : ZMod p) ≠ 0) ∧
    (raneyZeroRunNumber k r (last + 1) : ZMod p) ≠ 0

def wishpool_target_prop : Prop :=
  ∀ k r p : Nat, 0 < k → 0 < r → p.Prime → (¬ p ∣ k * r) →
    ∃ coefficients : Finset (Int × Int × Nat),
      (∀ abc ∈ coefficients, 0 < abc.2.2) ∧
      ∀ first last : Nat,
        raneyIsZeroRun k r p first last →
        (∀ earlierFirst earlierLast : Nat,
          earlierFirst < first →
          raneyIsZeroRun k r p earlierFirst earlierLast →
          earlierLast + 1 - earlierFirst ≤ last + 1 - first) →
        ∃ abc ∈ coefficients, ∃ m : Nat,
          (abc.2.2 : Int) * ((last + 1 - first : Nat) : Int) =
            abc.1 * (p : Int) ^ m + abc.2.1
