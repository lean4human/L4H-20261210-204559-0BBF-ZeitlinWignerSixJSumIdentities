import Mathlib

def wishpool_target_prop : Prop :=
  -- The natural labels represent twice the spins.
  let triangle (a b c : ℕ) : Prop :=
    a ≤ b + c ∧ b ≤ a + c ∧ c ≤ a + b ∧ (a + b + c) % 2 = 0
  letI triangleDecidable : ∀ a b c : ℕ, Decidable (triangle a b c) :=
    fun a b c =>
      inferInstanceAs (Decidable (a ≤ b + c ∧ b ≤ a + c ∧ c ≤ a + b ∧
        (a + b + c) % 2 = 0))
  let admissible (a b c d e f : ℕ) : Prop :=
    triangle a b c ∧ triangle a e f ∧ triangle d b f ∧ triangle d e c
  letI admissibleDecidable : ∀ a b c d e f : ℕ, Decidable (admissible a b c d e f) :=
    fun a b c d e f =>
      inferInstanceAs (Decidable (triangle a b c ∧ triangle a e f ∧
        triangle d b f ∧ triangle d e c))

  let deltaSq (a b c : ℕ) : ℚ :=
    ((Nat.factorial ((a + b - c) / 2) : ℚ) *
      Nat.factorial ((a + c - b) / 2) * Nat.factorial ((b + c - a) / 2)) /
      Nat.factorial ((a + b + c) / 2 + 1)

  let lower (a b c d e f : ℕ) : ℕ :=
    max (max ((a+b+c)/2) ((a+e+f)/2)) (max ((d+b+f)/2) ((d+e+c)/2))

  let upper (a b c d e f : ℕ) : ℕ :=
    min ((a+b+d+e)/2) (min ((b+c+e+f)/2) ((c+a+f+d)/2))

  let racahTerm (a b c d e f z : ℕ) : ℚ :=
    (-1 : ℚ)^z * Nat.factorial (z+1) /
     (Nat.factorial (z-(a+b+c)/2) * Nat.factorial (z-(a+e+f)/2) *
      Nat.factorial (z-(d+b+f)/2) * Nat.factorial (z-(d+e+c)/2) *
      Nat.factorial ((a+b+d+e)/2-z) * Nat.factorial ((b+c+e+f)/2-z) *
      Nat.factorial ((c+a+f+d)/2-z) : ℚ)

  let racahSum (a b c d e f : ℕ) : ℚ :=
    Finset.sum (Finset.range (upper a b c d e f + 1)) fun z =>
      if lower a b c d e f ≤ z then racahTerm a b c d e f z else 0

  let sixJ (a b c d e f : ℕ) : ℝ :=
    if admissible a b c d e f then
      Real.sqrt ((deltaSq a b c * deltaSq a e f * deltaSq d b f * deltaSq d e c : ℚ) : ℝ) *
        (racahSum a b c d e f : ℝ)
    else 0

  let W (N i j l : ℕ) : ℝ :=
    sixJ (2*i) (2*j) (2*l) (N-1) (N-1) (N-1)

  let Wij (N i j : ℕ) : ℝ :=
    sixJ (2*i) (N-1) (N-1) (2*j) (N-1) (N-1)

  let casimir (i : ℕ) : ℝ := (i : ℝ)*(i+1)

  ∀ N : ℕ, 2 ≤ N →
    (∀ j l : ℕ, 1 ≤ j ∧ j < N → 1 ≤ l ∧ l < N → j ≠ l →
      (Finset.sum (Finset.range (N-1)) fun i => (2*((i+1 : ℕ) : ℝ)+1)/casimir (i+1)*W N (i+1) j l^2) =
        1/((N : ℝ)* abs ((j : ℝ)-l) *(j+l+1))) ∧
    (∀ j l : ℕ, 1 ≤ j ∧ j < N → 1 ≤ l ∧ l < N →
      (Finset.sum (Finset.range (N-1)) fun i => (-1 : ℝ)^(i+1)*casimir (i+1)*(2*((i+1 : ℕ) : ℝ)+1)*
        W N (i+1) j l^2) = (-1 : ℝ)^(N+1)*(casimir j+casimir l)*Wij N l j) ∧
    (∀ j l : ℕ, 1 ≤ j ∧ j < N → 1 ≤ l ∧ l < N →
      (Finset.sum (Finset.range (N-1)) fun i => casimir (i+1)*(2*((i+1 : ℕ) : ℝ)+1)*W N (i+1) j l^2) =
        (((N : ℝ)^2-1)*(casimir j+casimir l)-2*casimir j*casimir l)/
          ((N : ℝ)*((N : ℝ)^2-1))) ∧
    (∀ j : ℕ, 1 ≤ j ∧ j < N →
      (Finset.sum (Finset.range (N-1)) fun i => (2*((i+1 : ℕ) : ℝ)+1)/casimir (i+1)*
        (1/(N : ℝ)+(-1 : ℝ)^(i+1+j+N)*Wij N (i+1) j)) = 2*(harmonic j : ℝ)/N)
