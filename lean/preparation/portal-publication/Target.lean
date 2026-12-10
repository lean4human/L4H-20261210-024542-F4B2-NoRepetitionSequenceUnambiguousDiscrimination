import Mathlib

open scoped BigOperators ComplexOrder Matrix MatrixOrder
open Matrix

/-- Ordered tuples with no repeated label. -/
abbrev NoRepetitionSequenceUnambiguousDiscrimination.Label (N k : ℕ) :=
  {x : Fin k → Fin N // Function.Injective x}

open NoRepetitionSequenceUnambiguousDiscrimination (Label)

/-- Unit vectors with a common real inner product on distinct labels. -/
def NoRepetitionSequenceUnambiguousDiscrimination.IsEquiangular
    {N : ℕ} (ψ : Fin N → Fin N → ℂ) (s : ℝ) : Prop :=
  (∀ i, star (ψ i) ⬝ᵥ ψ i = 1) ∧
  ∀ i j, i ≠ j → star (ψ i) ⬝ᵥ ψ j = (s : ℂ)

/-- The product state in the tensor product coordinate basis. -/
noncomputable def NoRepetitionSequenceUnambiguousDiscrimination.productState
    {N k : ℕ} (ψ : Fin N → Fin N → ℂ) (x : Label N k) (a : Fin k → Fin N) : ℂ :=
  ∏ j, ψ (x.val j) (a j)

/-- The conclusive and inconclusive effects form a POVM with zero wrong-label probability. -/
def NoRepetitionSequenceUnambiguousDiscrimination.IsUnambiguousMeasurement {N k : ℕ}
    (φ : Label N k → (Fin k → Fin N) → ℂ)
    (E : Label N k → Matrix (Fin k → Fin N) (Fin k → Fin N) ℂ)
    (E₀ : Matrix (Fin k → Fin N) (Fin k → Fin N) ℂ) : Prop :=
  (∀ x, (E x).PosSemidef) ∧ E₀.PosSemidef ∧
  (∑ x, E x) + E₀ = 1 ∧
  ∀ x y, y ≠ x → star (φ y) ⬝ᵥ (E x *ᵥ φ y) = 0

/-- The uniform average of the conclusive correct readouts. -/
noncomputable def NoRepetitionSequenceUnambiguousDiscrimination.averageSuccess {N k : ℕ}
    (φ : Label N k → (Fin k → Fin N) → ℂ)
    (E : Label N k → Matrix (Fin k → Fin N) (Fin k → Fin N) ℂ) : ℝ :=
  Finset.univ.expect (fun x => (star (φ x) ⬝ᵥ (E x *ᵥ φ x)).re)

/-- Sum the product effects whose local outcomes are assigned to the given output. -/
noncomputable def NoRepetitionSequenceUnambiguousDiscrimination.inducedEffect {N k : ℕ}
    (F : Option (Fin N) → Matrix (Fin N) (Fin N) ℂ)
    (d : (Fin k → Option (Fin N)) → Option (Label N k))
    (z : Option (Label N k)) : Matrix (Fin k → Fin N) (Fin k → Fin N) ℂ :=
  ∑ o, if d o = z then
    ((fun a b => ∏ j, F (o j) (a j) (b j)) :
      Matrix (Fin k → Fin N) (Fin k → Fin N) ℂ)
  else 0

open NoRepetitionSequenceUnambiguousDiscrimination (inducedEffect)

/-- Apply the same local POVM at each position and process the outcomes classically. -/
def NoRepetitionSequenceUnambiguousDiscrimination.IsProductProtocol {N k : ℕ}
    (F : Option (Fin N) → Matrix (Fin N) (Fin N) ℂ)
    (d : (Fin k → Option (Fin N)) → Option (Label N k))
    (E : Label N k → Matrix (Fin k → Fin N) (Fin k → Fin N) ℂ)
    (E₀ : Matrix (Fin k → Fin N) (Fin k → Fin N) ℂ) : Prop :=
  (∀ o, (F o).PosSemidef) ∧ (∑ o, F o) = 1 ∧
  (∀ x, E x = inducedEffect F d (some x)) ∧ E₀ = inducedEffect F d none

/-- The two branches of the proposed optimum on the range k ≤ N. -/
noncomputable def NoRepetitionSequenceUnambiguousDiscrimination.value (N k : ℕ) (s : ℝ) : ℝ :=
  if k < N then (1 - s) ^ k else (1 - s) ^ (N - 1) * (1 + (N - 1 : ℕ) * s)

open NoRepetitionSequenceUnambiguousDiscrimination
  (IsEquiangular productState IsUnambiguousMeasurement averageSuccess IsProductProtocol value)

/-- Conjecture 14, equations (49) and (50), as an upper bound and local attainment. -/
def wishpool_target_prop : Prop :=
  ∀ (N k : ℕ), 3 ≤ N → 2 ≤ k → k ≤ N →
  ∀ s : ℝ, 0 < s → s < 1 →
  ∀ ψ : Fin N → Fin N → ℂ, IsEquiangular ψ s →
    (∀ E E₀, IsUnambiguousMeasurement (productState (k := k) ψ) E E₀ →
      averageSuccess (productState (k := k) ψ) E ≤ value N k s) ∧
    ∃ F d E E₀, IsProductProtocol (k := k) F d E E₀ ∧
      IsUnambiguousMeasurement (productState (k := k) ψ) E E₀ ∧
      averageSuccess (productState (k := k) ψ) E = value N k s
