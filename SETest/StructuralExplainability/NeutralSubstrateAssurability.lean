/-
Copyright (c) 2026 Denise M. Case. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Denise M. Case
-/
module

import SE.StructuralExplainability.NeutralSubstrateAssurability

/-!
# Neutral Substrate and Structural Assurability Tests

Compile-time API tests, and an example with every part supplied:
a substrate that says "not both", and a framework that says nothing.
The referential regime shows that the theorems that take one are not empty.
-/

set_option autoImplicit false

namespace SETest.StructuralExplainability.NeutralSubstrateAssurability

open SE.CommonGround.Logic
open SE.CommonGround.Scope
open SE.Framework
open SE.NeutralSubstrate.Neutrality
open SE.Referent
open SE.StructuralExplainability
open SE.Substrate

#check @SE.StructuralExplainability.neutral_of_undeterminedAt
#check @SE.StructuralExplainability.undeterminedAt_iff_forall_neutral
#check @SE.StructuralExplainability.exists_undeterminedAt_atoms_and_not_neutral
#check @SE.StructuralExplainability.exists_neutral_and_not_undeterminedAt

/-- One entity, one occurrence, and one artifact. -/
def referents : ReferentCarriers.{0} where
  Entity := Unit
  Occurrence := Unit
  InstitutionalArtifact := Unit

/-- The simplest individuation account. -/
def individuation : IndividuationAccount Unit where
  Context := Unit
  Presentation := Unit
  presents := fun _ _ _ => True
  admissiblePresentation := fun _ _ => True
  one := fun _ _ => True
  sameUnit := fun _ _ _ => True

/-- The simplest co-reference account. -/
def coReference : CoReferenceAccount Unit where
  Context := Unit
  Reference := Unit
  coReference := fun _ _ _ => True

/-- The simplest persistence account. -/
def persistence : PersistenceAccount Unit where
  Setting := Unit
  Stage := Unit
  eligibleStage := fun _ _ => True
  persists := fun _ _ _ _ => True

/-- A complete referential regime. -/
def regime : ReferentialRegime referents where
  individuation := ⟨individuation, individuation, individuation⟩
  coReference := ⟨coReference, coReference, coReference⟩
  persistence := ⟨persistence, persistence, persistence⟩

/-- The formula that says two atoms are not both true. -/
def notBoth : Formula Bool := .neg (.conj (.atom true) (.atom false))

/-- A substrate that says "not both". -/
def substrate : SubstrateSystem.{0, 0, 0} (language Bool) referents where
  Carrier := Unit
  commitments := fun _ => {notBoth}
  referentialRegime := fun _ => regime

/-- A framework that says nothing. -/
def silent : FrameworkSystem.{0, 0} (language Bool).carrier where
  Carrier := Unit
  commitments := fun _ => MathlibMini.Set.ofPredicate fun _ => False
  evidentiallyGrounded := fun _ => True
  presentedAsInterpretiveFunction := fun _ => True
  hasNamedSource := fun _ => True
  hasDocumentedScope := fun _ => True
  hasCitableBasis := fun _ => True

/-- The vocabulary of both atoms. -/
def both : Vocabulary Bool := MathlibMini.Set.ofPredicate fun _ => True

theorem mem_both (a : Bool) : a ∈ both := MathlibMini.Set.mem_ofPredicate_iff.mpr trivial

/-- Every valuation satisfies the framework that says nothing. -/
theorem satisfies_silent (v : Valuation Bool) : Satisfies v (silent.commitments ()) :=
  fun _ hf => (MathlibMini.Set.mem_ofPredicate_iff.mp hf).elim

/-- The framework is admissible, so the example below is about a real framework. -/
example : () ∈ FrameworkClass (semanticConsequenceSystem Bool) silent :=
  mem_frameworkClass_iff.mpr (admissibleFramework_iff.mpr
    ⟨consistent_iff_satisfiable.mpr ⟨fun _ => True, satisfies_silent _⟩, trivial,
      documentedInterpretiveFunction_iff.mpr ⟨trivial, trivial, trivial, trivial⟩⟩)

/-- The substrate is neutral, because the framework settles nothing. -/
example : Neutral (semanticConsequenceSystem Bool) substrate () silent := by
  refine neutral_of_undeterminedAt (V := both) ⟨[true, false], fun a _ => by cases a <;> simp⟩
    (fun f hf => ?_) ⟨fun _ => False, fun f hf => ?_⟩ fun _ _ f _ ⟨u, hu⟩ ⟨u', hu'⟩ =>
      ⟨⟨u, satisfies_silent u, rfl, hu⟩, ⟨u', satisfies_silent u', rfl, hu'⟩⟩
  · exact MathlibMini.Set.mem_singleton_iff.mp hf ▸ ⟨mem_both true, mem_both false⟩
  · exact MathlibMini.Set.mem_singleton_iff.mp hf ▸ fun h => h.1

/-- The limits hold for a referential regime that exists. -/
example := exists_undeterminedAt_atoms_and_not_neutral regime
example := exists_neutral_and_not_undeterminedAt regime

end SETest.StructuralExplainability.NeutralSubstrateAssurability
