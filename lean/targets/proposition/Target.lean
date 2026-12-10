import Mathlib

/-- The residue of a natural number, represented in `[0, 2^k)`. -/
def VasilyevQuestion710.residue (k x : ℕ) : Fin (2 ^ k) :=
  ⟨x % (2 ^ k), Nat.mod_lt _ (Nat.two_pow_pos k)⟩

/-- The representative in `[1, 2^k]` used in Definition 5.3. -/
def VasilyevQuestion710.positiveRepresentative {k : ℕ} (r : Fin (2 ^ k)) : ℕ :=
  if r.val = 0 then 2 ^ k else r.val

/-- The periodic up-down map, where `S` is its set of up residues. -/
def VasilyevQuestion710.step {k : ℕ} (S : Finset (Fin (2 ^ k))) (x : ℕ) : ℕ :=
  if VasilyevQuestion710.residue k x ∈ S then (3 * x + 1) / 2 else (x + 1) / 2

/-- The two directed successors of each residue in Definition 5.3. -/
def VasilyevQuestion710.Edge {k : ℕ} (S : Finset (Fin (2 ^ k))) (r s : Fin (2 ^ k)) : Prop :=
  let g := VasilyevQuestion710.residue k
    (VasilyevQuestion710.step S (VasilyevQuestion710.positiveRepresentative r))
  s = g ∨ s = VasilyevQuestion710.residue k (g.val + (2 ^ k) / 2)

/-- A nonempty, strongly connected set of residues with no outgoing edge. -/
def VasilyevQuestion710.IsClosedClass {k : ℕ} (S C : Finset (Fin (2 ^ k))) : Prop :=
  C.Nonempty ∧
    (∀ r ∈ C, ∀ s, VasilyevQuestion710.Edge S r s → s ∈ C) ∧
    (∀ r ∈ C, ∀ s ∈ C, Relation.ReflTransGen (VasilyevQuestion710.Edge S) r s)

/-- For `k ≥ 1` each of the two distinct successors receives probability one half. -/
noncomputable def VasilyevQuestion710.transition {k : ℕ}
    (S : Finset (Fin (2 ^ k))) (r s : Fin (2 ^ k)) : ℝ := by
  classical
  exact if VasilyevQuestion710.Edge S r s then 1 / 2 else 0

/-- Stationary probability weights on a closed class, extended by zero outside it. -/
def VasilyevQuestion710.IsStationaryOn {k : ℕ} (S C : Finset (Fin (2 ^ k)))
    (μ : Fin (2 ^ k) → ℝ) : Prop :=
  (∀ r, 0 ≤ μ r) ∧
    (∀ r, r ∉ C → μ r = 0) ∧
    Finset.sum C μ = 1 ∧
    (∀ s ∈ C, μ s = Finset.sum C (fun r => μ r * VasilyevQuestion710.transition S r s))

/-- The stationary mass of the up residues in the class (Definition 5.8). -/
noncomputable def VasilyevQuestion710.effectiveUpFrequency {k : ℕ}
    (S C : Finset (Fin (2 ^ k))) (μ : Fin (2 ^ k) → ℝ) : ℝ :=
  Finset.sum (C ∩ S) μ

/-- Every nonempty simple cycle of the entire residue graph has multiplier less than one.
    The final vertex is the initial vertex and contributes no extra up step. -/
def VasilyevQuestion710.UniformlyDescending {k : ℕ}
    (S : Finset (Fin (2 ^ k))) : Prop :=
  ∀ (length : ℕ) (vertex : ℕ → Fin (2 ^ k)),
    0 < length → vertex length = vertex 0 →
    (∀ i j : ℕ, i < length → j < length → vertex i = vertex j → i = j) →
    (∀ i : ℕ, i < length →
      VasilyevQuestion710.Edge S (vertex i) (vertex (i + 1))) →
    let upCount := ((Finset.range length).filter fun i => vertex i ∈ S).card
    (3 : ℕ) ^ upCount < (2 : ℕ) ^ length

/-- Effective up-frequencies from all positive dyadic exponents, uniformly descending
    up-residue sets, and closed classes of their residue chains. -/
def VasilyevQuestion710.admissibleFrequencies : Set ℝ :=
  {p | ∃ (k : ℕ) (S C : Finset (Fin (2 ^ k))) (μ : Fin (2 ^ k) → ℝ),
    1 ≤ k ∧
      VasilyevQuestion710.UniformlyDescending S ∧
      VasilyevQuestion710.IsClosedClass S C ∧
      VasilyevQuestion710.IsStationaryOn S C μ ∧
      p = VasilyevQuestion710.effectiveUpFrequency S C μ}

/-- The least-upper-bound question in arXiv:2611.20344v2, Question 7.10. -/
def wishpool_target_prop : Prop :=
  IsLUB VasilyevQuestion710.admissibleFrequencies (Real.log 2 / Real.log 3)
