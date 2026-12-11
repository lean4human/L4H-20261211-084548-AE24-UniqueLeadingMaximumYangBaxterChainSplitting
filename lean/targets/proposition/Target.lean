import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (m : ℕ),
    let Word (n : ℕ) := Fin n → Fin (m + 1)
    let Chains (n : ℕ) := Word n →₀ Polynomial ℤ
    let R (a b : Fin (m + 1)) : (Fin (m + 1) × Fin (m + 1)) →₀ Polynomial ℤ :=
      if b ≤ a then Finsupp.single (b, a) 1
      else Finsupp.single (a, b) (1 - Polynomial.X) +
        Finsupp.single (b, a) Polynomial.X
    let move (n : ℕ) (pairIndex : Fin n → Fin n) (erase : Word (n + 1) → Word n)
        (steps : Fin (n + 1)) (word : Word (n + 1)) : Chains n :=
      Nat.rec (motive := fun k => k ≤ n → Word (n + 1) → Chains n)
        (fun _ w => Finsupp.single (erase w) 1)
        (fun k recur bound w =>
          let j := pairIndex ⟨k, by omega⟩
          Finsupp.linearCombination (Polynomial ℤ)
            (fun ab =>
              recur (by omega)
                (Function.update (Function.update w j.castSucc ab.1) j.succ ab.2))
            (R (w j.castSucc) (w j.succ)))
        steps.val (by
          have h := steps.isLt
          omega) word
    let boundary (n : ℕ) : Chains (n + 1) →ₗ[Polynomial ℤ] Chains n :=
      Finset.univ.sum fun i : Fin (n + 1) =>
        ((-1 : Polynomial ℤ) ^ (i.val + 1)) •
          (Finsupp.linearCombination (Polynomial ℤ)
            (move n id (fun w j => w j.succ) i) -
           Finsupp.linearCombination (Polynomial ℤ)
            (move n Fin.rev (fun w j => w j.castSucc) i.rev))
    let singleLeadingMaximum (n : ℕ) : Submodule (Polynomial ℤ) (Chains n) :=
      Finsupp.supported (Polynomial ℤ) (Polynomial ℤ)
        {w : Word n | ∃ h : 0 < n,
          w ⟨0, h⟩ = Fin.last m ∧ ∀ j : Fin n, 0 < j.val → w j < Fin.last m}
    ∃ p : ∀ n, Chains n →ₗ[Polynomial ℤ] singleLeadingMaximum n,
      (∀ n, (p n).comp (singleLeadingMaximum n).subtype = LinearMap.id) ∧
      ∀ (n : ℕ) (c : Chains (n + 1)),
        (p n (boundary n c) : Chains n) =
          boundary n (p (n + 1) c : Chains (n + 1))
