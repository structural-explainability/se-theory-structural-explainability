/-
Copyright (c) 2026 Denise M. Case. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Denise M. Case
-/
module

import SE.StructuralExplainability.OperationalIdentityAssurability

/-!
# Operational Identity and Structural Assurability Tests

Compile-time API tests, and one example with no commitments at all:
looking at every record does not guarantee an answer,
while observing a difference settles that the two are distinct.
-/

set_option autoImplicit false

namespace SETest.StructuralExplainability.OperationalIdentityAssurability

open SE.OperationalIdentity
open SE.Persistence
open SE.StructuralAssurability
open SE.StructuralExplainability

#check @SE.StructuralExplainability.recordWorlds
#check @SE.StructuralExplainability.recordSamenessClaim
#check @SE.StructuralExplainability.valueObservation
#check @SE.StructuralExplainability.observedValues
#check @SE.StructuralExplainability.observe_eq_observedValues_iff_completes
#check @SE.StructuralExplainability.compatibleIdentity_iff_exists_world
#check @SE.StructuralExplainability.realizable_iff_not_evidenceInconsistent
#check @SE.StructuralExplainability.decidedTrueAt_iff_samenessSettled
#check @SE.StructuralExplainability.decidedFalseAt_iff_distinctnessSettled
#check @SE.StructuralExplainability.undeterminedAt_iff_identityOpen
#check @SE.StructuralExplainability.claimResolvedBy_values_iff_not_undetermined

/-- No commitments. -/
def none : Bool → Bool → Prop := fun _ _ => False

theorem undetermined_none : Undetermined none none false true := by
  constructor
  · intro h
    have hle : ∀ u v, none u v → u = v := fun _ _ hn => False.elim hn
    have heq : false = true :=
      Generated.le_of_equivalence ⟨fun _ => rfl, Eq.symm, Eq.trans⟩ hle h
    exact Bool.noConfusion heq
  · rintro ⟨_, _, hn, _⟩
    exact hn

/-- Looking at every record does not guarantee an answer. -/
example :
    ¬ claimResolvedBy (recordWorlds (V := Bool) none none) (valueObservation fun _ => True)
      (recordSamenessClaim false true) :=
  fun h => (claimResolvedBy_values_iff_not_undetermined _).mp h undetermined_none

/-- Every record is observed, and each shows its own value. -/
def different : Bool → Option Bool := fun r => some r

/-- An observed difference still settles that the two records are distinct. -/
example :
    decidedFalseAt (recordWorlds none none) (valueObservation fun r => (different r).isSome)
      (recordSamenessClaim false true) (observedValues different) := by
  refine decidedFalseAt_iff_distinctnessSettled.mpr
    ⟨⟨Eq, ⟨⟨fun _ => rfl, Eq.symm, Eq.trans⟩, fun _ _ h => False.elim h,
      fun _ _ h => False.elim h⟩, id, fun _ _ h => Option.some.inj h, fun _ _ h => h⟩, ?_⟩
  rintro E ⟨_, c, hc, hm⟩ h
  have heq : false = true := (hc false false rfl).symm.trans ((hm _ _ h).trans (hc true true rfl))
  exact Bool.noConfusion heq

end SETest.StructuralExplainability.OperationalIdentityAssurability
