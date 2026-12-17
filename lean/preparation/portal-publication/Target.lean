import Mathlib

/-- The cycle is represented by cyclic successors on its distinct vertices. -/
def Erdos555ForcesEvenCycle (k n m : ℕ) : Prop :=
  ∀ coloring : Sym2 (Fin m) → Fin k,
    ∃ (embed : Fin (2 * n) ↪ Fin m) (color : Fin k),
      ∀ u v : Fin (2 * n),
        ((u.val + 1) % (2 * n) = v.val ∨ (v.val + 1) % (2 * n) = u.val) →
          coloring (Sym2.mk (embed u) (embed v)) = color

def Erdos555IsRamseyNumber (k n r : ℕ) : Prop :=
  IsLeast {m : ℕ | Erdos555ForcesEvenCycle k n m} r

def wishpool_target_prop : Prop :=
  ∃ R : ℕ → ℕ,
    (∀ k : ℕ, 1 ≤ k → Erdos555IsRamseyNumber k 2 (R k)) ∧
    ∀ ε : ℝ, 0 < ε → ∃ K : ℕ, 1 ≤ K ∧
      ∀ k : ℕ, K ≤ k →
        |(R k : ℝ) / (k : ℝ)^2 - 1| < ε
