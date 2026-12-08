import Mathlib.Data.Set.Card
import Mathlib.Data.List.Range
import Mathlib.RingTheory.PowerSeries.Basic

open PowerSeries

/-- A classical occurrence chooses increasing values for the ranks and
    realizes the resulting word as a subsequence. Equal ranks use one value. -/
def ElizaldeLuo1233And1322.occurs (pattern word : List ℕ) : Prop :=
  let ranks := pattern.foldr max 0
  ∃ value : ℕ → ℕ,
    (∀ r, 1 ≤ r → r < ranks → value r < value (r + 1)) ∧
    (∀ r, 1 ≤ r → r ≤ ranks → value r ∈ word) ∧
    (pattern.map value).Sublist word

/-- Words on two copies of each letter from 1 through n, avoiding nesting
    and every additional pattern in the list. -/
def ElizaldeLuo1233And1322.avoiders (n : ℕ) (patterns : List (List ℕ)) : Set (List ℕ) :=
  {word | word.Perm ((List.range' 1 n).flatMap fun i => [i, i]) ∧
    ¬ occurs [1, 2, 2, 1] word ∧ ¬ occurs [2, 1, 1, 2] word ∧
    ∀ pattern ∈ patterns, ¬ occurs pattern word}

/-- The coefficient of degree n is the cardinality of the avoidance class. -/
noncomputable def ElizaldeLuo1233And1322.generatingFunction
    (patterns : List (List ℕ)) : PowerSeries ℤ :=
  PowerSeries.mk fun n => ((avoiders n patterns).ncard : ℤ)

/-- Elizalde and Luo, arXiv:2412.00336v6, Section 4, Table 4,
    row {1233, 1322}. The quadratic determines the series including degree zero. -/
def wishpool_target_prop : Prop :=
  let R := ElizaldeLuo1233And1322.generatingFunction [[1, 2, 3, 3], [1, 3, 2, 2]]
  X * R ^ 2 - (1 - X) ^ 2 * R + (1 - X) ^ 2 = 0
