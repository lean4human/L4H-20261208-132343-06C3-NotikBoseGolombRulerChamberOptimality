import Mathlib.Algebra.Algebra.Basic
import Mathlib.Basic.Real.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.GroupTheory.OrderOfElement

open scoped BigOperators

/-- The labelled distances are indexed by increasing pairs of mark indices. -/
def NotikBose.Label (n : ℕ) : Type := {p : Fin (n + 1) × Fin (n + 1) // p.1 < p.2}

/-- The sum of kept gaps starting at mark `i` and ending at mark `j`. -/
def NotikBose.intervalSum {A : Type} [AddCommMonoid A] {n : ℕ} (g : Fin n → A) (i j : ℕ) : A :=
  ∑ k : Fin n, if i ≤ k.val ∧ k.val < j then g k else 0

/-- The labelled distance from the first mark of the pair to the second. -/
def NotikBose.distance {A : Type} [AddCommMonoid A] {n : ℕ}
    (g : Fin n → A) (p : NotikBose.Label n) : A :=
  NotikBose.intervalSum g p.val.1.val p.val.2.val

/-- The reference distances are distinct. The candidate has unit separation from zero
and between distances in the reference order. -/
def NotikBose.ChamberOrder {A : Type} [AddCommMonoid A] [One A] [LE A] {n : ℕ}
    (reference : Fin n → ℕ) (g : Fin n → A) : Prop :=
  (∀ p q : NotikBose.Label n,
    NotikBose.distance reference p = NotikBose.distance reference q → p = q) ∧
    (∀ p : NotikBose.Label n, 1 ≤ NotikBose.distance g p) ∧
    ∀ p q : NotikBose.Label n, NotikBose.distance reference p < NotikBose.distance reference q →
      NotikBose.distance g p + 1 ≤ NotikBose.distance g q

/-- The reference distances are distinct, and the reference is the only shortest point
of its real chamber. The first mark is fixed at zero in gap coordinates. -/
def NotikBose.UniqueShortest {n : ℕ} (g : Fin n → ℕ) : Prop :=
  NotikBose.ChamberOrder g (fun i => (g i : ℝ)) ∧
    ∀ x : Fin n → ℝ, NotikBose.ChamberOrder g x →
      NotikBose.intervalSum x 0 n ≤ ((NotikBose.intervalSum g 0 n : ℕ) : ℝ) → x = fun i => (g i : ℝ)

/-- The cut starts at a member of the cyclic set. The omitted gap has size
`N - NotikBose.intervalSum g 0 n` and is at least as large as every kept gap. -/
def NotikBose.LargestGapCut {N n : ℕ} (residues : Fin N → Prop) (start : Fin N)
    (g : Fin n → ℕ) : Prop :=
  (∀ i : Fin n, 0 < g i) ∧ NotikBose.intervalSum g 0 n < N ∧
    (∀ i : Fin n, g i ≤ N - NotikBose.intervalSum g 0 n) ∧
    ∀ r : Fin N, residues r ↔
      ∃ i : Fin (n + 1), r.val = (start.val + NotikBose.intervalSum g 0 i.val) % N

/-- The exponents on the affine line through the generator, multiplied by `u` modulo
the order of the multiplicative group. -/
def NotikBose.BoseResidue {F K : Type} [Field F] [Field K] [Algebra F K] {N : ℕ}
    (theta : K) (u : ℕ) (r : Fin N) : Prop :=
  ∃ e : Fin N, r.val = (u * e.val) % N ∧
    ∃ a : F, theta ^ e.val = theta + algebraMap F K a

/-- The Bose assertion over every finite base field and quadratic extension. -/
def wishpool_target_prop : Prop :=
  ∀ (q : ℕ) (F K : Type) [Field F] [Field K] [Algebra F K] [Finite F],
    Nat.card F = q → Nat.card K = q ^ 2 →
    ∀ (theta : K) (u : ℕ), orderOf theta = q ^ 2 - 1 →
      u.Coprime (q ^ 2 - 1) →
      ∀ (start : Fin (q ^ 2 - 1)) (g : Fin (q - 1) → ℕ),
        NotikBose.LargestGapCut (NotikBose.BoseResidue (F := F) theta u) start g →
          NotikBose.UniqueShortest g
