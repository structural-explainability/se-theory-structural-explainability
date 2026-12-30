/-
Copyright (c) 2026 Denise M. Case. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Denise M. Case
-/
module

public import SE.StructuralExplainability.CommonGroundAssurability

/-!
# Neutral Substrate and Structural Assurability

Neutral Substrate asks whether a substrate is neutral relative to its
admissible frameworks. Structural Assurability asks whether a claim is
undetermined. Common Ground joins them: a substrate is neutral when every
admissible framework is neutral on the vocabulary of its commitments.

This module proves that a substrate is neutral when its commitments are
satisfiable and lie in a finite vocabulary, and every admissible framework leaves
undetermined every formula over that vocabulary that logic alone does not settle.

No assumption says that the frameworks are satisfiable.
An admissible framework is consistent by definition, and here that means satisfiable.

The condition is exact for the vocabulary as a whole. It holds exactly when every
substrate with satisfiable commitments over the vocabulary is neutral
(`undeterminedAt_iff_forall_neutral`).

Two limits are proved with it:

* Leaving each atom undetermined is not enough
  (`exists_undeterminedAt_atoms_and_not_neutral`).
* The condition is not necessary for a single substrate. A substrate can be neutral
  while an admissible framework settles an atom that its commitments use
  (`exists_neutral_and_not_undeterminedAt`).

This module introduces no new concept.
The results hold for Common Ground's classical propositional logic.
-/

set_option autoImplicit false

namespace SE.StructuralExplainability

open SE.CommonGround.Logic
open SE.CommonGround.Result
open SE.Framework
open SE.NeutralSubstrate.Neutrality
open SE.Referent
open SE.StructuralAssurability
open SE.Substrate

universe u v w x

public section

/-! ### Undetermined formulas make a substrate neutral -/

-- RR.DEFINES: SE.StructuralExplainability.neutral_of_undeterminedAt
/--
A substrate whose commitments are satisfiable and lie in a finite vocabulary is
neutral when every admissible framework leaves undetermined every formula over
that vocabulary that is true under some valuation and false under another.
-/
theorem neutral_of_undeterminedAt
    {Atom : Type u}
    {R : ReferentCarriers.{v}}
    {S : SubstrateSystem.{u, v, w} (language Atom) R}
    {s : S.Carrier}
    {M : FrameworkSystem.{u, x} (language Atom).carrier}
    {V : Vocabulary Atom}
    (hfinite : ∃ atoms : List Atom, ∀ a, a ∈ V → a ∈ atoms)
    (hvocabulary : TheoryIn V (S.commitments s))
    (hsatisfiable : ∃ v : Valuation Atom, Satisfies v (S.commitments s))
    (hundetermined :
      ∀ framework,
        framework ∈ FrameworkClass (semanticConsequenceSystem Atom) M →
          ∀ f, FormulaIn V f → (∃ v, eval v f) → (∃ v, ¬ eval v f) →
            undeterminedAt (frameworkWorlds (M.commitments framework)) noEvidence
              (formulaClaim f) ()) :
    Neutral (semanticConsequenceSystem Atom) S s M :=
  neutral_of_neutralOn hvocabulary hsatisfiable fun framework hframework =>
    (neutralOn_iff_undeterminedAt hfinite
      (consistent_iff_satisfiable.mp
        (admissibleFramework_iff.mp (mem_frameworkClass_iff.mp hframework)).1)).mpr
      (hundetermined framework hframework)

/-! ### The condition is exact for a whole vocabulary -/

/-- One substrate with the given commitments. -/
private def substrateOf {Atom : Type u} {R : ReferentCarriers.{v}}
    (regime : ReferentialRegime R) (T : MathlibMini.Set (Formula Atom)) :
    SubstrateSystem.{u, v, w} (language Atom) R where
  Carrier := PUnit
  commitments := fun _ => T
  referentialRegime := fun _ => regime

/-- One framework with the given commitments. It meets every other condition. -/
private def frameworkOf {Atom : Type u} (F : MathlibMini.Set (Formula Atom)) :
    FrameworkSystem.{u, x} (language Atom).carrier where
  Carrier := PUnit
  commitments := fun _ => F
  evidentiallyGrounded := fun _ => True
  presentedAsInterpretiveFunction := fun _ => True
  hasNamedSource := fun _ => True
  hasDocumentedScope := fun _ => True
  hasCitableBasis := fun _ => True

/-- An admissible framework is satisfiable. -/
private theorem satisfiable_of_mem {Atom : Type u}
    {M : FrameworkSystem.{u, x} (language Atom).carrier} {framework : M.Carrier}
    (h : framework ∈ FrameworkClass (semanticConsequenceSystem Atom) M) :
    ∃ w, Satisfies w (M.commitments framework) :=
  consistent_iff_satisfiable.mp
    (admissibleFramework_iff.mp (mem_frameworkClass_iff.mp h)).1

/-- A substrate is neutral exactly when it is satisfiable with each admissible framework. -/
private theorem neutral_iff_satisfiable {Atom : Type u} {R : ReferentCarriers.{v}}
    {S : SubstrateSystem.{u, v, w} (language Atom) R} {s : S.Carrier}
    {M : FrameworkSystem.{u, x} (language Atom).carrier} :
    Neutral (semanticConsequenceSystem Atom) S s M ↔
      ∀ framework, framework ∈ FrameworkClass (semanticConsequenceSystem Atom) M →
        ∃ w, Satisfies w (S.commitments s) ∧ Satisfies w (M.commitments framework) := by
  rw [neutral_iff_extensionStability, extensionStability_iff]
  refine forall_congr' fun framework => imp_congr Iff.rfl ?_
  exact consistent_iff_satisfiable.trans (exists_congr fun w => satisfies_combine_iff)

-- RR.DEFINES: SE.StructuralExplainability.undeterminedAt_iff_forall_neutral
/--
For a finite vocabulary, every admissible framework leaves undetermined every
formula over it that is true under some valuation and false under another,
exactly when every substrate whose commitments are satisfiable and lie in the
vocabulary is neutral.
-/
theorem undeterminedAt_iff_forall_neutral
    {Atom : Type u}
    {R : ReferentCarriers.{v}}
    (regime : ReferentialRegime R)
    {M : FrameworkSystem.{u, x} (language Atom).carrier}
    {V : Vocabulary Atom}
    (hfinite : ∃ atoms : List Atom, ∀ a, a ∈ V → a ∈ atoms) :
    (∀ framework,
        framework ∈ FrameworkClass (semanticConsequenceSystem Atom) M →
          ∀ f, FormulaIn V f → (∃ v, eval v f) → (∃ v, ¬ eval v f) →
            undeterminedAt (frameworkWorlds (M.commitments framework)) noEvidence
              (formulaClaim f) ()) ↔
      ∀ (S : SubstrateSystem.{u, v, w} (language Atom) R) (s : S.Carrier),
        TheoryIn V (S.commitments s) → (∃ v, Satisfies v (S.commitments s)) →
          Neutral (semanticConsequenceSystem Atom) S s M := by
  refine ⟨fun h S s hV hs => neutral_of_undeterminedAt hfinite hV hs h, ?_⟩
  intro h framework hframework f hf ⟨u, hu⟩ ⟨u', hu'⟩
  -- A single formula over the vocabulary, taken as the commitments, is compatible.
  have key : ∀ g, FormulaIn V g → (∃ v, eval v g) →
      ∃ w, eval w g ∧ Satisfies w (M.commitments framework) := by
    intro g hg ⟨v, hv⟩
    have hsingle : ∀ w, Satisfies w ({g} : MathlibMini.Set (Formula Atom)) ↔ eval w g := by
      refine fun w =>
        ⟨fun hw => hw g (MathlibMini.Set.mem_singleton_iff.mpr rfl), fun hw k hk => ?_⟩
      exact MathlibMini.Set.mem_singleton_iff.mp hk ▸ hw
    have hneutral := h (substrateOf regime {g}) PUnit.unit
      (fun k hk => MathlibMini.Set.mem_singleton_iff.mp hk ▸ hg) ⟨v, (hsingle v).mpr hv⟩
    obtain ⟨w, hw, hF⟩ := neutral_iff_satisfiable.mp hneutral framework hframework
    exact ⟨w, (hsingle w).mp hw, hF⟩
  obtain ⟨w, hw, hF⟩ := key f hf ⟨u, hu⟩
  obtain ⟨w', hw', hF'⟩ := key (.neg f) hf ⟨u', hu'⟩
  exact ⟨⟨w, hF, rfl, hw⟩, ⟨w', hF', rfl, hw'⟩⟩

/-! ### Limits -/

-- RR.DEFINES: SE.StructuralExplainability.exists_undeterminedAt_atoms_and_not_neutral
/--
Leaving each atom undetermined is not enough. Some substrate with satisfiable
commitments is not neutral, although every admissible framework leaves every
atom undetermined. There are only two atoms.
-/
theorem exists_undeterminedAt_atoms_and_not_neutral
    {R : ReferentCarriers.{v}} (regime : ReferentialRegime R) :
    ∃ (S : SubstrateSystem.{0, v, 0} (language Bool) R) (s : S.Carrier)
      (M : FrameworkSystem.{0, 0} (language Bool).carrier),
      (∃ v, Satisfies v (S.commitments s)) ∧
        (∀ framework,
          framework ∈ FrameworkClass (semanticConsequenceSystem Bool) M →
            ∀ a, undeterminedAt (frameworkWorlds (M.commitments framework)) noEvidence
              (formulaClaim (Formula.atom a)) ()) ∧
          ¬ Neutral (semanticConsequenceSystem Bool) S s M := by
  obtain ⟨F, hatoms, hnot⟩ := exists_undeterminedAt_atoms_and_not_neutralOn
  obtain ⟨⟨w₀, hw₀, _⟩, _⟩ := hatoms true
  have hmem : PUnit.unit ∈ FrameworkClass (semanticConsequenceSystem Bool)
      (frameworkOf.{0, 0} F) :=
    mem_frameworkClass_iff.mpr (admissibleFramework_iff.mpr
      ⟨consistent_iff_satisfiable.mpr ⟨w₀, hw₀⟩, trivial,
        documentedInterpretiveFunction_iff.mpr ⟨trivial, trivial, trivial, trivial⟩⟩)
  apply Classical.byContradiction
  intro hno
  -- Otherwise every substrate would be neutral, and so the framework would be too.
  have hall := (undeterminedAt_iff_forall_neutral.{0, v, 0, 0} regime
    (M := frameworkOf F) (V := MathlibMini.Set.ofPredicate fun _ : Bool => True)
    ⟨[true, false], fun a _ => by cases a <;> simp⟩).mpr fun S s _ hs =>
      Classical.byContradiction fun hn => hno ⟨S, s, frameworkOf F, hs, fun _ _ => hatoms, hn⟩
  exact hnot ((neutralOn_iff_undeterminedAt
    ⟨[true, false], fun a _ => by cases a <;> simp⟩ ⟨w₀, hw₀⟩).mpr (hall _ hmem))

-- RR.DEFINES: SE.StructuralExplainability.exists_neutral_and_not_undeterminedAt
/--
The condition is not necessary for a single substrate. Some substrate is neutral
although an admissible framework settles an atom that its commitments use.
The substrate says that at least one of two atoms is true.
The framework says that the first one is.
-/
theorem exists_neutral_and_not_undeterminedAt
    {R : ReferentCarriers.{v}} (regime : ReferentialRegime R) :
    ∃ (S : SubstrateSystem.{0, v, 0} (language Bool) R) (s : S.Carrier)
      (M : FrameworkSystem.{0, 0} (language Bool).carrier) (framework : M.Carrier),
      S.commitments s =
          {Formula.neg (.conj (.neg (.atom true)) (.neg (.atom false)))} ∧
        framework ∈ FrameworkClass (semanticConsequenceSystem Bool) M ∧
          Neutral (semanticConsequenceSystem Bool) S s M ∧
            ¬ undeterminedAt (frameworkWorlds (M.commitments framework)) noEvidence
              (formulaClaim (Formula.atom true)) () := by
  have hF : ∀ w : Valuation Bool,
      Satisfies w ({Formula.atom true} : MathlibMini.Set (Formula Bool)) ↔ w true := by
    refine fun w => ⟨fun h => h _ (MathlibMini.Set.mem_singleton_iff.mpr rfl), fun h k hk => ?_⟩
    exact MathlibMini.Set.mem_singleton_iff.mp hk ▸ h
  have hw : Satisfies (fun _ => True) ({Formula.atom true} : MathlibMini.Set (Formula Bool)) :=
    (hF _).mpr trivial
  refine ⟨substrateOf regime _, PUnit.unit, frameworkOf {Formula.atom true}, PUnit.unit,
    rfl, ?_, ?_, ?_⟩
  · exact mem_frameworkClass_iff.mpr (admissibleFramework_iff.mpr
      ⟨consistent_iff_satisfiable.mpr ⟨_, hw⟩, trivial,
        documentedInterpretiveFunction_iff.mpr ⟨trivial, trivial, trivial, trivial⟩⟩)
  · refine neutral_iff_satisfiable.mpr fun _ _ => ⟨fun _ => True, fun k hk => ?_, hw⟩
    exact MathlibMini.Set.mem_singleton_iff.mp hk ▸ fun h => h.1 trivial
  · rintro ⟨_, w, hsat, _, hn⟩
    exact hn ((hF w).mp hsat)

end

end SE.StructuralExplainability
