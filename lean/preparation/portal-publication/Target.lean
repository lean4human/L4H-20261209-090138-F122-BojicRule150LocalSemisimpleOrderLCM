import Mathlib

open Polynomial UniqueFactorizationMonoid

abbrev BojicRule150Target.P := Polynomial (ZMod 2)

abbrev BojicRule150Target.Mod (f : BojicRule150Target.P) :=
  BojicRule150Target.P ⧸ Ideal.span {f}

noncomputable def BojicRule150Target.project (f : BojicRule150Target.P) :
    BojicRule150Target.P →+* BojicRule150Target.Mod f :=
  Ideal.Quotient.mk _

noncomputable def BojicRule150Target.cycle (q : ℕ) : BojicRule150Target.P := X ^ q - 1

noncomputable def BojicRule150Target.multiplier (n : ℕ) :
    BojicRule150Target.P := 1 + X + X ^ (n - 1)

noncomputable def BojicRule150Target.factors (q : ℕ) : Finset BojicRule150Target.P :=
  (normalizedFactors (BojicRule150Target.cycle q)).toFinset

/-- The distinct monic irreducible factors of `X ^ q - 1` other than `X + 1`. -/
noncomputable def BojicRule150Target.nontrivialFactors (q : ℕ) : Finset BojicRule150Target.P :=
  (BojicRule150Target.factors q).erase (X + 1)

abbrev BojicRule150Target.Local (f : BojicRule150Target.P) (m : ℕ) :=
  BojicRule150Target.Mod (f ^ (2 ^ m))

noncomputable def BojicRule150Target.localMultiplier (n : ℕ) (f : BojicRule150Target.P) (m : ℕ) :
    BojicRule150Target.Local f m :=
  BojicRule150Target.project (f ^ (2 ^ m)) (BojicRule150Target.multiplier n)

/-- The power selecting the odd-order part of the local multiplier when `3 ∤ 2 ^ k - 1`. -/
noncomputable def BojicRule150Target.semisimplePart (k m : ℕ) (f : BojicRule150Target.P) :
    BojicRule150Target.Local f m :=
  BojicRule150Target.localMultiplier (2 ^ m * (2 ^ k - 1)) f m ^ ((2 ^ k) ^ m)

/-- Ana Bojić, arXiv:2611.33216v1, §2.3, p. 5. -/
def wishpool_target_prop : Prop :=
  ∀ (k m : ℕ), (¬ 3 ∣ 2 ^ k - 1) →
    (BojicRule150Target.nontrivialFactors (2 ^ k - 1)).lcm
        (fun f => orderOf (BojicRule150Target.semisimplePart k m f)) = 2 ^ k - 1
