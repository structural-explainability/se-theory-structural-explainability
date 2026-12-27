/-
Copyright (c) 2026 Denise M. Case. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Denise M. Case
-/
module

import SE.StructuralExplainability.PersistenceAssurability

/-!
# Persistence and Structural Assurability Tests

Compile-time API tests, and one example with no commitments at all:
asking whether two states are the same resolves the claim,
and asking nothing does not.
-/

set_option autoImplicit false

namespace SETest.StructuralExplainability.PersistenceAssurability

open SE.Persistence
open SE.StructuralAssurability
open SE.StructuralExplainability

#check @SE.StructuralExplainability.identityWorlds
#check @SE.StructuralExplainability.samenessClaim
#check @SE.StructuralExplainability.answerObservation
#check @SE.StructuralExplainability.noObservation
#check @SE.StructuralExplainability.sameAnswers_iff_indistinguishable
#check @SE.StructuralExplainability.settledByAnswers_iff_settledAt
#check @SE.StructuralExplainability.maySettle_iff_exists_settledAt
#check @SE.StructuralExplainability.guaranteesSettlement_iff_claimResolvedBy
#check @SE.StructuralExplainability.decidedTrueAt_iff_required
#check @SE.StructuralExplainability.decidedFalseAt_iff_forbidden
#check @SE.StructuralExplainability.undeterminedAt_iff_undetermined
#check @SE.StructuralExplainability.claimResolvedBy_iff_exists_joins

/-- No commitments. -/
def none : Bool → Bool → Prop := fun _ _ => False

/-- The one query: are `false` and `true` the same? -/
def direct : Bool → Bool → Prop := fun u v => u = false ∧ v = true

theorem undetermined_none : Undetermined none none false true := by
  constructor
  · intro h
    have hle : ∀ u v, none u v → u = v := fun _ _ hn => False.elim hn
    have heq : false = true :=
      Generated.le_of_equivalence ⟨fun _ => rfl, Eq.symm, Eq.trans⟩ hle h
    exact Bool.noConfusion heq
  · rintro ⟨_, _, hn, _⟩
    exact hn

/-- Asking the question itself resolves the claim. -/
example :
    claimResolvedBy (identityWorlds (Admissible none none)) (answerObservation direct)
      (samenessClaim false true) :=
  (claimResolvedBy_iff_exists_joins undetermined_none).mpr
    ⟨false, true, ⟨rfl, rfl⟩, Or.inl ⟨Generated.refl _, Generated.refl _⟩⟩

/-- Asking nothing does not. -/
example :
    ¬ claimResolvedBy (identityWorlds (Admissible none none)) (answerObservation none)
      (samenessClaim false true) := by
  intro h
  obtain ⟨_, _, hq, _⟩ := (claimResolvedBy_iff_exists_joins undetermined_none).mp h
  exact hq

end SETest.StructuralExplainability.PersistenceAssurability
