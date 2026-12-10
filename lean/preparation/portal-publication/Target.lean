import Mathlib

/-- The local map in equation (10) of Araoka and Tokihiro. -/
def AraokaTokihiroPeriod.rmat {V : Type*} [AddCommGroup V]
    (f : V → V) (x y : V) : V × V :=
  (y + f (x + y), x - f (x + y))

/-- The auxiliary value entering a cell, starting at the initial boundary. -/
def AraokaTokihiroPeriod.carry {V : Type*} [AddCommGroup V]
    (f : V → V) {N : ℕ} (x : Fin N → V) (b : V) : ℕ → V
  | 0 => b
  | i + 1 => if h : i < N then (AraokaTokihiroPeriod.rmat f (x ⟨i, h⟩)
      (AraokaTokihiroPeriod.carry f x b i)).2 else AraokaTokihiroPeriod.carry f x b i

/-- One helical update of the cell values and boundary value. -/
def AraokaTokihiroPeriod.step {V : Type*} [AddCommGroup V]
    (f : V → V) {N : ℕ} (s : (Fin N → V) × V) : (Fin N → V) × V :=
  (fun i => (AraokaTokihiroPeriod.rmat f (s.1 i)
    (AraokaTokihiroPeriod.carry f s.1 s.2 i)).1, AraokaTokihiroPeriod.carry f s.1 s.2 N)

/-- Araoka and Tokihiro, Conjecture 9 in arXiv:2602.17148v1. -/
def wishpool_target_prop : Prop :=
  ∀ (F : Type) [Field F] [Fintype F] [CharP F 2] (f : F → F), f.Bijective →
    (∀ x y, f x + f (x + f y) = f (x + f (y + f x))) →
    ∀ N : ℕ, (AraokaTokihiroPeriod.step f (N := N))^[Fintype.card F] = id
