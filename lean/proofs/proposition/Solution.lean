-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Combinatorics.WeakAscent.WeakAscentClass215

private theorem class215Occurs_iff_upstream (pattern word : List ℕ) :
    class215Occurs pattern word ↔
      D5.S3.Combinatorics.Nonnesting.NonnestingDefs.Occurs pattern word := by
  unfold class215Occurs D5.S3.Combinatorics.Nonnesting.NonnestingDefs.Occurs
    D5.S3.Combinatorics.Nonnesting.NonnestingDefs.letters
    D5.S3.Combinatorics.ArrowWilfDefs.Contains
  constructor
  · rintro ⟨values, increasing, inWord, sublist⟩
    exact ⟨values, increasing, inWord, sublist, by simp⟩
  · rintro ⟨values, increasing, inWord, sublist, _⟩
    exact ⟨values, increasing, inWord, sublist⟩

private theorem class215Avoiders_eq_upstream (n : ℕ) (patterns : List (List ℕ)) :
    class215Avoiders n patterns =
      D5.S3.Combinatorics.WeakAscent.WeakAscentQuadrupleDefs.avoiders n patterns := by
  apply Set.ext
  intro word
  simp only [class215Avoiders, D5.S3.Combinatorics.WeakAscent.WeakAscentQuadrupleDefs.avoiders,
    Set.mem_setOf_eq, class215IsWeakAscent, class215WeakAscents,
    D5.S3.Combinatorics.WeakAscent.WeakAscentDefs.IsWeakAscent,
    D5.S3.Combinatorics.WeakAscent.WeakAscentDefs.wasc, class215Occurs_iff_upstream]

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro n
  simpa only [class215Avoiders_eq_upstream] using
    (D5.S3.Combinatorics.WeakAscent.WeakAscentClass215.result n)
