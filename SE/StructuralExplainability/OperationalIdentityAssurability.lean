/-
Copyright (c) 2026 Denise M. Case. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Denise M. Case
-/
module

public import SE.OperationalIdentity.Matching
public import SE.StructuralAssurability.Layer30_Core.Settlement

/-!
# Operational Identity and Structural Assurability

Operational Identity asks what the observed values of records establish about
which records are the same individual.
Structural Assurability asks whether evidence resolves a claim.
Its definitions cover any worlds, any claim, and any observation.

The first question is a case of the second:

* a world is an admissible identity relation together with a value for every
  record, where identical records have equal values;
* the claim is that `x` and `y` are the same;
* the observation is the values of the records that are looked at.

This module proves that the two theories agree on that case.
Each theory keeps its own definitions and neither depends on the other.
The four abbreviations only translate between them.

`claimResolvedBy_values_iff_not_undetermined` then states a limit.
Choosing which records to look at is guaranteed to resolve a sameness claim
only when the commitments had already settled it.
A particular observation may still settle the claim: an observed difference
can establish that two records are distinct.

Operational Identity's assumptions are unchanged.
Identical records have equal values, matching is not assumed to imply identity,
an unobserved value may be any value, and the number of individuals is not
limited. Under other assumptions the limit may not hold.
-/

set_option autoImplicit false

namespace SE.StructuralExplainability

open SE.OperationalIdentity
open SE.Persistence
open SE.StructuralAssurability

public section

variable {R V : Type}

/-! ### Translation -/

-- RR.DEFINES: SE.StructuralExplainability.recordWorlds
/--
The possible worlds for records with values: an admissible identity relation
and a value for every record, where identical records have equal values.
-/
abbrev recordWorlds (P D : R → R → Prop) : WorldSpace ((R → R → Prop) × (R → V)) where
  admissible := fun w => Admissible P D w.1 ∧ ∀ r s, w.1 r s → w.2 r = w.2 s

-- RR.DEFINES: SE.StructuralExplainability.recordSamenessClaim
/-- The claim that records `x` and `y` are the same individual. -/
abbrev recordSamenessClaim (x y : R) : Claim ((R → R → Prop) × (R → V)) where
  holds := fun w => w.1 x y

-- RR.DEFINES: SE.StructuralExplainability.valueObservation
/-- The observation consisting of the values of the records in `A`. -/
abbrev valueObservation (A : R → Prop) :
    ObservationModel ((R → R → Prop) × (R → V)) ({r : R // A r} → V) where
  observe := fun w r => w.2 r.1

-- RR.DEFINES: SE.StructuralExplainability.observedValues
/-- The values in a partial observation, for the records that were observed. -/
abbrev observedValues (obs : R → Option V) : {r : R // (obs r).isSome} → V :=
  fun r => (obs r.1).get r.2

variable {P D : R → R → Prop} {obs : R → Option V} {x y : R}

/-! ### Judgments from observed values -/

-- RR.DEFINES: SE.StructuralExplainability.observe_eq_observedValues_iff_completes
/-- A world produces the observed values exactly when its values complete them. -/
theorem observe_eq_observedValues_iff_completes {E : R → R → Prop} {c : R → V} :
    (valueObservation fun r => (obs r).isSome).observe (E, c) = observedValues obs ↔ Completes obs c := by
  constructor
  · intro h r a hr
    have hs : (obs r).isSome := by simp [hr]
    have hv := congrFun h ⟨r, hs⟩
    simpa [observedValues, hr] using hv
  · intro h
    funext r
    exact h r.1 _ (Option.some_get r.2).symm

-- RR.DEFINES: SE.StructuralExplainability.compatibleIdentity_iff_exists_world
/--
An identity relation is compatible with the evidence exactly when some
admissible world has that relation and produces the observed values.
-/
theorem compatibleIdentity_iff_exists_world {E : R → R → Prop} :
    CompatibleIdentity P D obs E ↔
      ∃ c, (recordWorlds P D).admissible (E, c) ∧
        (valueObservation fun r => (obs r).isSome).observe (E, c) = observedValues obs := by
  constructor
  · rintro ⟨ha, c, hc, hm⟩
    exact ⟨c, ⟨ha, hm⟩, observe_eq_observedValues_iff_completes.mpr hc⟩
  · rintro ⟨c, ⟨ha, hm⟩, hc⟩
    exact ⟨ha, c, observe_eq_observedValues_iff_completes.mp hc, hm⟩

-- RR.DEFINES: SE.StructuralExplainability.realizable_iff_not_evidenceInconsistent
/--
Some admissible world produces the observed values exactly when the evidence is
not inconsistent.
-/
theorem realizable_iff_not_evidenceInconsistent :
    realizable (recordWorlds P D) (valueObservation fun r => (obs r).isSome)
        (observedValues obs) ↔
      ¬ EvidenceInconsistent P D obs := by
  unfold EvidenceInconsistent
  rw [Classical.not_not]
  constructor
  · rintro ⟨⟨E, c⟩, ha, ho⟩
    exact ⟨E, compatibleIdentity_iff_exists_world.mpr ⟨c, ha, ho⟩⟩
  · rintro ⟨E, h⟩
    obtain ⟨c, ha, ho⟩ := compatibleIdentity_iff_exists_world.mp h
    exact ⟨(E, c), ha, ho⟩

-- RR.DEFINES: SE.StructuralExplainability.decidedTrueAt_iff_samenessSettled
/--
Sameness is decided true at the observed values exactly when Operational
Identity counts sameness as settled.
-/
theorem decidedTrueAt_iff_samenessSettled :
    decidedTrueAt (recordWorlds P D) (valueObservation fun r => (obs r).isSome)
        (recordSamenessClaim x y) (observedValues obs) ↔
      SamenessSettled P D obs x y := by
  constructor
  · rintro ⟨hr, h⟩
    refine ⟨Classical.not_not.mp (realizable_iff_not_evidenceInconsistent.mp hr), fun E hE => ?_⟩
    obtain ⟨c, ha, ho⟩ := compatibleIdentity_iff_exists_world.mp hE
    exact h (E, c) ha ho
  · rintro ⟨hr, h⟩
    exact ⟨realizable_iff_not_evidenceInconsistent.mpr (Classical.not_not.mpr hr),
      fun w ha ho => h w.1 (compatibleIdentity_iff_exists_world.mpr ⟨w.2, ha, ho⟩)⟩


-- RR.DEFINES: SE.StructuralExplainability.decidedFalseAt_iff_distinctnessSettled
/--
Sameness is decided false at the observed values exactly when Operational
Identity counts distinctness as settled.
-/
theorem decidedFalseAt_iff_distinctnessSettled :
    decidedFalseAt (recordWorlds P D) (valueObservation fun r => (obs r).isSome)
        (recordSamenessClaim x y) (observedValues obs) ↔
      DistinctnessSettled P D obs x y := by
  constructor
  · rintro ⟨hr, h⟩
    refine ⟨Classical.not_not.mp (realizable_iff_not_evidenceInconsistent.mp hr), fun E hE => ?_⟩
    obtain ⟨c, ha, ho⟩ := compatibleIdentity_iff_exists_world.mp hE
    exact h (E, c) ha ho
  · rintro ⟨hr, h⟩
    exact ⟨realizable_iff_not_evidenceInconsistent.mpr (Classical.not_not.mpr hr),
      fun w ha ho => h w.1 (compatibleIdentity_iff_exists_world.mpr ⟨w.2, ha, ho⟩)⟩


-- RR.DEFINES: SE.StructuralExplainability.undeterminedAt_iff_identityOpen
/--
Sameness is undetermined at the observed values exactly when Operational
Identity counts it as open.
-/
theorem undeterminedAt_iff_identityOpen :
    undeterminedAt (recordWorlds P D) (valueObservation fun r => (obs r).isSome)
        (recordSamenessClaim x y) (observedValues obs) ↔
      IdentityOpen P D obs x y := by
  constructor
  · rintro ⟨⟨w, ha, ho, h⟩, ⟨w', ha', ho', h'⟩⟩
    exact ⟨⟨w.1, compatibleIdentity_iff_exists_world.mpr ⟨w.2, ha, ho⟩, h⟩,
      ⟨w'.1, compatibleIdentity_iff_exists_world.mpr ⟨w'.2, ha', ho'⟩, h'⟩⟩
  · rintro ⟨⟨E, hE, h⟩, ⟨E', hE', h'⟩⟩
    obtain ⟨c, ha, ho⟩ := compatibleIdentity_iff_exists_world.mp hE
    obtain ⟨c', ha', ho'⟩ := compatibleIdentity_iff_exists_world.mp hE'
    exact ⟨⟨(E, c), ha, ho, h⟩, ⟨(E', c'), ha', ho', h'⟩⟩


/-! ### What the connection gives -/

-- RR.DEFINES: SE.StructuralExplainability.claimResolvedBy_values_iff_not_undetermined
/--
Looking at the values of any chosen records is guaranteed to resolve whether
`x` and `y` are the same exactly when the commitments do not leave it
undetermined. The choice of records makes no difference.
-/
theorem claimResolvedBy_values_iff_not_undetermined [Nonempty V] (A : R → Prop) :
    claimResolvedBy (recordWorlds (V := V) P D) (valueObservation A)
        (recordSamenessClaim x y) ↔
      ¬ Undetermined P D x y := by
  constructor
  · intro hresolved hu
    have hc : Consistent P D :=
      Classical.byContradiction fun hn => hu.2 (forbidden_of_not_consistent hn x y)
    obtain ⟨⟨E, hE, h⟩, ⟨E', hE', h'⟩⟩ := (undetermined_iff hc).mp hu
    obtain ⟨v⟩ := ‹Nonempty V›
    exact h' ((hresolved (left := (E, fun _ => v)) (right := (E', fun _ => v))
      ⟨hE, fun _ _ _ => rfl⟩ ⟨hE', fun _ _ _ => rfl⟩ rfl).mp h)
  · intro hn w w' hw hw' _
    have hc := consistent_of_admissible hw.1
    rcases Classical.not_and_iff_not_or_not.mp hn with h | h
    · have hall := (required_iff_forall_admissible hc).mp (Classical.not_not.mp h)
      exact ⟨fun _ => hall _ hw'.1, fun _ => hall _ hw.1⟩
    · have hnone := forbidden_iff_forall_admissible.mp (Classical.not_not.mp h)
      exact ⟨fun k => absurd k (hnone _ hw.1), fun k => absurd k (hnone _ hw'.1)⟩

end

end SE.StructuralExplainability
