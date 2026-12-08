-- trureturing-ref: 16ce4fe3b8422b0542e46736327f4bcae9168545
import Target
import D5.S3.Combinatorics.Nonnesting.NonnestingRoyalHigh

open D5.S3.Combinatorics.Nonnesting

private theorem occurs_iff (pattern word : List ℕ) :
    ElizaldeLuo1233And1322.occurs pattern word ↔ NonnestingDefs.Occurs pattern word := by
  simp [ElizaldeLuo1233And1322.occurs, NonnestingDefs.Occurs, NonnestingDefs.letters,
    D5.S3.Combinatorics.ArrowWilfDefs.Contains]

private theorem avoiders_eq (n : ℕ) (patterns : List (List ℕ)) :
    ElizaldeLuo1233And1322.avoiders n patterns = NonnestingDefs.avoiders n patterns := by
  ext word
  simp only [ElizaldeLuo1233And1322.avoiders, NonnestingDefs.avoiders, Set.mem_ofPred_eq, occurs_iff]

private theorem generatingFunction_eq (patterns : List (List ℕ)) :
    ElizaldeLuo1233And1322.generatingFunction patterns = NonnestingDefs.gf patterns := by
  simp only [ElizaldeLuo1233And1322.generatingFunction, NonnestingDefs.gf, avoiders_eq]

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  rw [generatingFunction_eq]
  exact NonnestingRoyalHigh.result
