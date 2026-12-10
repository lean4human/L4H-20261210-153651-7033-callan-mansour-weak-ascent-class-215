import Mathlib

/-- Count the adjacent pairs in weakly increasing order. -/
def class215WeakAscents (word : List ℕ) : ℕ :=
  ((word.zip word.tail).filter fun pair => pair.1 ≤ pair.2).length

/-- The first letter is zero, and each later letter is bounded using its preceding prefix. -/
def class215IsWeakAscent (word : List ℕ) : Prop :=
  ∀ i < word.length, word.getD i 0 ≤ if i = 0 then 0 else 1 + class215WeakAscents (word.take i)

/-- Patterns use ranks starting at one. A mapped pattern must appear as a subsequence. -/
def class215Occurs (pattern word : List ℕ) : Prop :=
  ∃ values : ℕ → ℕ,
    (∀ i, 1 ≤ i → i < pattern.foldr max 0 → values i < values (i + 1)) ∧
    (∀ i, 1 ≤ i → i ≤ pattern.foldr max 0 → values i ∈ word) ∧
    (pattern.map values).Sublist word

def class215Avoiders (n : ℕ) (patterns : List (List ℕ)) : Set (List ℕ) :=
  {word | word.length = n ∧ class215IsWeakAscent word ∧
    ∀ pattern ∈ patterns, ¬ class215Occurs pattern word}

def wishpool_target_prop : Prop :=
  ∀ n : ℕ,
    (class215Avoiders n [[2, 1, 1], [2, 1, 2], [2, 2, 1], [3, 1, 2]]).ncard =
    (class215Avoiders n [[1, 3, 2], [2, 1, 2], [3, 1, 2], [3, 2, 1]]).ncard
