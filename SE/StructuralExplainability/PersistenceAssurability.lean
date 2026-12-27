/-
Copyright (c) 2026 Denise M. Case. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Denise M. Case
-/
module

public import SE.Persistence
public import SE.StructuralAssurability.Layer30_Core.Settlement

/-!
# Persistence and Structural Assurability

Structural Assurability asks whether evidence resolves a claim.
Its definitions cover any worlds, any claim, and any observation.

Persistence asks whether answers to sameness queries settle whether two
states are the same individual.
That is one case of the general question:

* the worlds are the admissible identity relations;
* the claim is that `x` and `y` are the same;
* the observation is the list of answers.

This module proves that the two theories agree on that case.
Each theory keeps its own definitions and neither depends on the other.
The theorems here are what keeps them in agreement: if either definition
changed its meaning, these proofs would no longer compile.

The four abbreviations below only translate between the two theories.
They introduce no new concept.

Persistence's setting is unchanged. Queries are fixed in advance, and
answers are complete and truthful.
`claimResolvedBy_iff_exists_joins` also places no limit on the number of
individuals.
-/

set_option autoImplicit false

namespace SE.StructuralExplainability

open SE.Persistence
open SE.StructuralAssurability

public section

variable {C : Type}

/-! ### Translation -/

-- RR.DEFINES: SE.StructuralExplainability.identityWorlds
/-- The admissible identity relations, taken as the admissible worlds. -/
abbrev identityWorlds (Adm : (C → C → Prop) → Prop) : WorldSpace (C → C → Prop) where
  admissible := Adm

-- RR.DEFINES: SE.StructuralExplainability.samenessClaim
/-- The claim that `x` and `y` are the same individual. -/
abbrev samenessClaim (x y : C) : Claim (C → C → Prop) where
  holds := fun E => E x y

-- RR.DEFINES: SE.StructuralExplainability.answerObservation
/-- The observation consisting of the answers to the queries in `S`. -/
abbrev answerObservation (S : C → C → Prop) :
    ObservationModel (C → C → Prop) ({query : C × C // S query.1 query.2} → Prop) where
  observe := fun E query => E query.1.1 query.1.2

-- RR.DEFINES: SE.StructuralExplainability.noObservation
/-- The observation that reveals nothing. Only the commitments constrain the worlds. -/
abbrev noObservation : ObservationModel (C → C → Prop) Unit where
  observe := fun _ => ()

/-! ### Settling a claim by answers -/

-- RR.DEFINES: SE.StructuralExplainability.sameAnswers_iff_indistinguishable
/--
Two identity relations give the same answers exactly when they are
indistinguishable to an observer who sees only those answers.
-/
theorem sameAnswers_iff_indistinguishable {S E E' : C → C → Prop} :
    SameAnswers S E E' ↔ indistinguishable (answerObservation S) E E' := by
  constructor
  · intro h
    funext query
    exact propext (h _ _ query.2)
  · intro h u v hS
    exact iff_of_eq (congrFun h ⟨(u, v), hS⟩)

-- RR.DEFINES: SE.StructuralExplainability.settledByAnswers_iff_settledAt
/--
The answers of an admissible relation settle whether `x` and `y` are the same
exactly when that claim is settled at the observation of those answers.
-/
theorem settledByAnswers_iff_settledAt {Adm : (C → C → Prop) → Prop}
    {S E : C → C → Prop} (hE : Adm E) {x y : C} :
    SettledByAnswers Adm S E x y ↔
      settledAt (identityWorlds Adm) (answerObservation S) (samenessClaim x y)
        ((answerObservation S).observe E) := by
  constructor
  · intro h
    refine ⟨⟨E, hE, rfl⟩, ?_⟩
    intro left right hleft hright hol hor
    exact (h left hleft (sameAnswers_iff_indistinguishable.mpr hol.symm)).symm.trans
      (h right hright (sameAnswers_iff_indistinguishable.mpr hor.symm))
  · intro h E' hE' hs
    exact h.2 hE hE' rfl (sameAnswers_iff_indistinguishable.mp hs).symm

-- RR.DEFINES: SE.StructuralExplainability.maySettle_iff_exists_settledAt
/--
Queries may settle whether `x` and `y` are the same exactly when that claim is
settled at some observation of their answers.
-/
theorem maySettle_iff_exists_settledAt {Adm : (C → C → Prop) → Prop}
    {S : C → C → Prop} {x y : C} :
    MaySettle Adm S x y ↔
      ∃ answers,
        settledAt (identityWorlds Adm) (answerObservation S) (samenessClaim x y) answers := by
  constructor
  · rintro ⟨E, hE, h⟩
    exact ⟨_, (settledByAnswers_iff_settledAt hE).mp h⟩
  · rintro ⟨_, ⟨E, hE, rfl⟩, h⟩
    exact ⟨E, hE, (settledByAnswers_iff_settledAt hE).mpr ⟨⟨E, hE, rfl⟩, h⟩⟩

-- RR.DEFINES: SE.StructuralExplainability.guaranteesSettlement_iff_claimResolvedBy
/--
Queries guarantee settlement of whether `x` and `y` are the same exactly when
their answers resolve that claim.
-/
theorem guaranteesSettlement_iff_claimResolvedBy {Adm : (C → C → Prop) → Prop}
    {S : C → C → Prop} {x y : C} :
    GuaranteesSettlement Adm S x y ↔
      claimResolvedBy (identityWorlds Adm) (answerObservation S) (samenessClaim x y) := by
  constructor
  · intro h left right hleft hright hsame
    exact h left hleft right hright (sameAnswers_iff_indistinguishable.mpr hsame)
  · intro h E hE E' hE' hs
    exact h hE hE' (sameAnswers_iff_indistinguishable.mp hs)

/-! ### Judgments from commitments alone -/

-- RR.DEFINES: SE.StructuralExplainability.decidedTrueAt_iff_required
/--
With no further observation, sameness is decided true exactly when the
commitments are consistent and require it.
-/
theorem decidedTrueAt_iff_required {P D : C → C → Prop} {x y : C} :
    decidedTrueAt (identityWorlds (Admissible P D)) noObservation (samenessClaim x y) () ↔
      Consistent P D ∧ Required P x y := by
  constructor
  · rintro ⟨⟨E, hE, _⟩, h⟩
    have hc := consistent_of_admissible hE
    exact ⟨hc, (required_iff_forall_admissible hc).mpr fun E hE => h E hE rfl⟩
  · rintro ⟨hc, h⟩
    exact ⟨⟨_, admissible_generated_of_consistent hc, rfl⟩,
      fun E hE _ => (required_iff_forall_admissible hc).mp h E hE⟩

-- RR.DEFINES: SE.StructuralExplainability.decidedFalseAt_iff_forbidden
/--
With no further observation, sameness is decided false exactly when the
commitments are consistent and forbid it.
-/
theorem decidedFalseAt_iff_forbidden {P D : C → C → Prop} {x y : C} :
    decidedFalseAt (identityWorlds (Admissible P D)) noObservation (samenessClaim x y) () ↔
      Consistent P D ∧ Forbidden P D x y := by
  constructor
  · rintro ⟨⟨E, hE, _⟩, h⟩
    exact ⟨consistent_of_admissible hE,
      forbidden_iff_forall_admissible.mpr fun E hE => h E hE rfl⟩
  · rintro ⟨hc, h⟩
    exact ⟨⟨_, admissible_generated_of_consistent hc, rfl⟩,
      fun E hE _ => forbidden_iff_forall_admissible.mp h E hE⟩

-- RR.DEFINES: SE.StructuralExplainability.undeterminedAt_iff_undetermined
/--
With no further observation, sameness is undetermined in Structural
Assurability exactly when the commitments are consistent and leave it
undetermined in Persistence.
-/
theorem undeterminedAt_iff_undetermined {P D : C → C → Prop} {x y : C} :
    undeterminedAt (identityWorlds (Admissible P D)) noObservation (samenessClaim x y) () ↔
      Consistent P D ∧ Undetermined P D x y := by
  constructor
  · rintro ⟨⟨E, hE, _, h⟩, ⟨E', hE', _, h'⟩⟩
    have hc := consistent_of_admissible hE
    exact ⟨hc, fun hr => h' ((required_iff_forall_admissible hc).mp hr E' hE'),
      fun hf => forbidden_iff_forall_admissible.mp hf E hE h⟩
  · rintro ⟨hc, hr, hf⟩
    rw [required_iff_forall_admissible hc] at hr
    rw [forbidden_iff_forall_admissible] at hf
    exact ⟨Classical.byContradiction fun hn => hf fun E hE h => hn ⟨E, hE, rfl, h⟩,
      Classical.byContradiction fun hn => hr fun E hE =>
        Classical.byContradiction fun h => hn ⟨E, hE, rfl, h⟩⟩

/-! ### What the connection gives -/

-- RR.DEFINES: SE.StructuralExplainability.claimResolvedBy_iff_exists_joins
/--
When the commitments leave open whether `x` and `y` are the same, answers to
sameness queries resolve that claim exactly when some query joins the two.
No limit is placed on the number of individuals.
-/
theorem claimResolvedBy_iff_exists_joins {P D S : C → C → Prop} {x y : C}
    (hundetermined : Undetermined P D x y) :
    claimResolvedBy (identityWorlds (Admissible P D)) (answerObservation S)
        (samenessClaim x y) ↔
      ∃ u v, S u v ∧ Joins P x y u v :=
  guaranteesSettlement_iff_claimResolvedBy.symm.trans
    (guaranteesSettlement_iff_exists_joins hundetermined)

end

end SE.StructuralExplainability
