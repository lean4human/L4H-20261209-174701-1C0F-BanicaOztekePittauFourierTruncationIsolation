import Mathlib

open scoped BigOperators Topology
open scoped Matrix.Norms.Elementwise

/-- The Fourier matrix of prime order p restricted to rows in S, keeping every column. -/
noncomputable def BanicaFourierTruncation.partialFourier (p : ℕ) [NeZero p]
    (S : Finset (ZMod p)) : Matrix S (ZMod p) ℂ :=
  fun s j => Complex.exp (2 * Real.pi * Complex.I * ((s.1.val * j.val : ℕ) : ℂ) / p)

/-- Partial complex Hadamard matrices have unit-modulus entries and orthogonal rows. -/
def BanicaFourierTruncation.IsPartialHadamard {m n : Type*} [Fintype n]
    (H : Matrix m n ℂ) : Prop :=
  (∀ i j, ‖H i j‖ = 1) ∧ ∀ i k, i ≠ k → ∑ j, H i j * star (H k j) = 0

/-- A real-analytic curve through H that is partial Hadamard near zero. -/
def BanicaFourierTruncation.IsDeformation {m n : Type*} [Fintype m] [Fintype n]
    (H : Matrix m n ℂ) (γ : ℝ → Matrix m n ℂ) : Prop :=
  ContDiff ℝ ⊤ γ ∧ γ 0 = H ∧
    ∀ᶠ t in 𝓝 (0 : ℝ), BanicaFourierTruncation.IsPartialHadamard (γ t)

/-- A curve is trivial when it is locally given by row and column phases. -/
def BanicaFourierTruncation.IsTrivialDeformation {m n : Type*}
    (H : Matrix m n ℂ) (γ : ℝ → Matrix m n ℂ) : Prop :=
  ∃ (a : m → ℝ → ℝ) (b : n → ℝ → ℝ), ∀ᶠ t in 𝓝 (0 : ℝ), ∀ i j,
    γ t i j = H i j * Complex.exp (Complex.I * ((a i t + b j t : ℝ) : ℂ))

/-- Analytic isolation modulo row and column phases. -/
def BanicaFourierTruncation.IsolatedPartialHadamard {m n : Type*} [Fintype m] [Fintype n]
    (H : Matrix m n ℂ) : Prop :=
  ∀ γ, BanicaFourierTruncation.IsDeformation H γ →
    BanicaFourierTruncation.IsTrivialDeformation H γ

/-- Analytic formulation of Banica–Özteke–Pittau, Conjecture 1.14. -/
def wishpool_target_prop : Prop :=
  ∃ ε : ℝ, 0 < ε ∧ ∀ p : ℕ, ∀ hp : p.Prime, ∀ S : Finset (ZMod p),
    haveI : NeZero p := ⟨hp.ne_zero⟩
    (1 - ε) * (p : ℝ) ≤ (S.card : ℝ) →
      BanicaFourierTruncation.IsolatedPartialHadamard
        (BanicaFourierTruncation.partialFourier p S)
