/-
Copyright (c) 2026 Denise M. Case. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Denise M. Case
-/
module

public import SE.CommonGround
public import SE.StructuralAssurability.Layer30_Core.Settlement

/-!
# Common Ground and Structural Assurability

Structural Assurability asks whether evidence resolves a claim.
Its definitions cover any worlds, any claim, and any observation.

Common Ground asks whether a framework is neutral on a vocabulary:
whether it permits every valuation of that vocabulary.
Its answer is connected to one case of the general question:

* the worlds are the valuations that satisfy the framework;
* the claim is that a formula is true;
* the observation reveals nothing, so only the framework constrains the worlds.

This module proves that a neutral framework leaves undetermined every formula
over the vocabulary that logic alone does not settle.
For a finite vocabulary and a satisfiable framework, that is exactly what
neutrality means.

Leaving each atom undetermined is not enough.
`exists_undeterminedAt_atoms_and_not_neutralOn` gives a framework that does so
and is not neutral.

Each theory keeps its own definitions and neither depends on the other.
The three abbreviations below only translate between the two theories.
They introduce no new concept.

The results hold for Common Ground's classical propositional logic.
-/

set_option autoImplicit false

namespace SE.StructuralExplainability

open SE.CommonGround.Logic
open SE.CommonGround.Scope
open SE.StructuralAssurability

universe u

public section

variable {Atom : Type u}

/-! ### Translation -/

-- RR.DEFINES: SE.StructuralExplainability.frameworkWorlds
/-- The valuations that satisfy a framework, taken as the admissible worlds. -/
abbrev frameworkWorlds (F : MathlibMini.Set (Formula Atom)) : WorldSpace (Valuation Atom) where
  admissible := fun v => Satisfies v F

-- RR.DEFINES: SE.StructuralExplainability.formulaClaim
/-- The claim that a formula is true. -/
abbrev formulaClaim (f : Formula Atom) : Claim (Valuation Atom) where
  holds := fun v => eval v f

-- RR.DEFINES: SE.StructuralExplainability.noEvidence
/-- The observation that reveals nothing. Only the framework constrains the worlds. -/
abbrev noEvidence : ObservationModel (Valuation Atom) Unit where
  observe := fun _ => ()

/-! ### Neutrality leaves formulas undetermined -/

-- RR.DEFINES: SE.StructuralExplainability.undeterminedAt_of_neutralOn
/--
A framework that is neutral on a vocabulary leaves undetermined every formula
over that vocabulary that is true under some valuation and false under another.
-/
theorem undeterminedAt_of_neutralOn {V : Vocabulary Atom}
    {F : MathlibMini.Set (Formula Atom)} (hneutral : NeutralOn V F)
    {f : Formula Atom} (hf : FormulaIn V f)
    (htrue : ∃ v, eval v f) (hfalse : ∃ v, ¬ eval v f) :
    undeterminedAt (frameworkWorlds F) noEvidence (formulaClaim f) () := by
  obtain ⟨u, hu⟩ := htrue
  obtain ⟨u', hu'⟩ := hfalse
  obtain ⟨w, hw, ha⟩ := hneutral u
  obtain ⟨w', hw', ha'⟩ := hneutral u'
  exact ⟨⟨w, hw, rfl, (eval_congr ha f hf).mpr hu⟩,
    ⟨w', hw', rfl, fun he => hu' ((eval_congr ha' f hf).mp he)⟩⟩

/--
For a list of atoms, some formula over `V` is true under exactly the valuations
that agree with `u` on the listed atoms of `V`.
-/
private theorem exists_formula_of_list (V : Vocabulary Atom) (u : Valuation Atom)
    (atoms : List Atom) :
    ∃ f, FormulaIn V f ∧ ∀ w, eval w f ↔ ∀ a ∈ atoms, a ∈ V → (w a ↔ u a) := by
  induction atoms with
  | nil => exact ⟨.neg .bot, trivial, fun w => ⟨fun _ a ha => (by cases ha), fun _ h => h⟩⟩
  | cons b atoms ih =>
    obtain ⟨g, hg, hs⟩ := ih
    by_cases hb : b ∈ V
    · by_cases hu : u b
      · refine ⟨.conj (.atom b) g, ⟨hb, hg⟩, fun w => ?_⟩
        rw [eval_conj, eval_atom, hs]
        constructor
        · rintro ⟨h, h'⟩ a ha haV
          rcases List.mem_cons.mp ha with rfl | ha
          · exact ⟨fun _ => hu, fun _ => h⟩
          · exact h' a ha haV
        · exact fun h => ⟨(h b List.mem_cons_self hb).mpr hu,
            fun a ha => h a (List.mem_cons_of_mem _ ha)⟩
      · refine ⟨.conj (.neg (.atom b)) g, ⟨hb, hg⟩, fun w => ?_⟩
        rw [eval_conj, eval_neg, eval_atom, hs]
        constructor
        · rintro ⟨h, h'⟩ a ha haV
          rcases List.mem_cons.mp ha with rfl | ha
          · exact ⟨fun x => (h x).elim, fun x => (hu x).elim⟩
          · exact h' a ha haV
        · exact fun h => ⟨fun x => hu ((h b List.mem_cons_self hb).mp x),
            fun a ha => h a (List.mem_cons_of_mem _ ha)⟩
    · refine ⟨g, hg, fun w => ?_⟩
      rw [hs]
      constructor
      · intro h a ha haV
        rcases List.mem_cons.mp ha with rfl | ha
        · exact (hb haV).elim
        · exact h a ha haV
      · exact fun h a ha => h a (List.mem_cons_of_mem _ ha)

-- RR.DEFINES: SE.StructuralExplainability.neutralOn_iff_undeterminedAt
/--
A satisfiable framework is neutral on a finite vocabulary exactly when it leaves
undetermined every formula over that vocabulary that is true under some valuation
and false under another.
-/
theorem neutralOn_iff_undeterminedAt {V : Vocabulary Atom}
    {F : MathlibMini.Set (Formula Atom)}
    (hfinite : ∃ atoms : List Atom, ∀ a, a ∈ V → a ∈ atoms)
    (hsatisfiable : ∃ w, Satisfies w F) :
    NeutralOn V F ↔
      ∀ f, FormulaIn V f → (∃ v, eval v f) → (∃ v, ¬ eval v f) →
        undeterminedAt (frameworkWorlds F) noEvidence (formulaClaim f) () := by
  refine ⟨fun h f hf ht hn => undeterminedAt_of_neutralOn h hf ht hn, fun h u => ?_⟩
  obtain ⟨atoms, hatoms⟩ := hfinite
  obtain ⟨f, hf, hs⟩ := exists_formula_of_list V u atoms
  have hpermits : ∀ w, Satisfies w F → eval w f → Permits V F u :=
    fun w hw he => ⟨w, hw, fun a ha => (hs w).mp he a (hatoms a ha) ha⟩
  by_cases hc : ∃ v, ¬ eval v f
  · obtain ⟨⟨w, hw, _, he⟩, _⟩ := h f hf ⟨u, (hs u).mpr fun _ _ _ => Iff.rfl⟩ hc
    exact hpermits w hw he
  · obtain ⟨w, hw⟩ := hsatisfiable
    exact hpermits w hw (Classical.byContradiction fun hn => hc ⟨w, hn⟩)

/-! ### Single claims are not enough -/

-- RR.DEFINES: SE.StructuralExplainability.exists_undeterminedAt_atoms_and_not_neutralOn
/--
Some framework leaves every atom undetermined and is still not neutral.
The witness says only that two atoms are not both true.
-/
theorem exists_undeterminedAt_atoms_and_not_neutralOn :
    ∃ F : MathlibMini.Set (Formula Bool),
      (∀ a, undeterminedAt (frameworkWorlds F) noEvidence (formulaClaim (Formula.atom a)) ()) ∧
        ¬ NeutralOn (MathlibMini.Set.ofPredicate fun _ => True) F := by
  have hsat : ∀ v : Valuation Bool,
      Satisfies v ({Formula.neg (Formula.conj (Formula.atom true) (Formula.atom false))} :
        MathlibMini.Set (Formula Bool)) ↔ ¬ (v true ∧ v false) := by
    intro v
    refine ⟨fun h => h _ (MathlibMini.Set.mem_singleton_iff.mpr rfl), fun h f hf => ?_⟩
    have heq := MathlibMini.Set.mem_singleton_iff.mp hf
    subst heq
    exact h
  refine ⟨_, fun a => ⟨⟨fun b => b = a, (hsat _).mpr ?_, rfl, rfl⟩,
    ⟨fun _ => False, (hsat _).mpr fun h => h.1, rfl, fun h => h⟩⟩, fun h => ?_⟩
  · rintro ⟨ht, hf⟩
    exact Bool.noConfusion (ht.trans hf.symm)
  · obtain ⟨w, hw, ha⟩ := h fun _ => True
    have hall : ∀ b, w b := fun b =>
      (ha b (MathlibMini.Set.mem_ofPredicate_iff.mpr trivial)).mpr trivial
    exact (hsat w).mp hw ⟨hall _, hall _⟩

end

end SE.StructuralExplainability
