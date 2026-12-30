/-
Copyright (c) 2026 Denise M. Case. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Denise M. Case
-/
module

import SE.StructuralExplainability.CommonGroundAssurability

/-!
# Common Ground and Structural Assurability Tests

Compile-time API tests, and two examples:
a framework that says nothing leaves an atom undetermined,
and a framework that asserts an atom is not neutral on it.
-/

set_option autoImplicit false

namespace SETest.StructuralExplainability.CommonGroundAssurability

open SE.CommonGround.Logic
open SE.CommonGround.Scope
open SE.StructuralAssurability
open SE.StructuralExplainability

#check @SE.StructuralExplainability.frameworkWorlds
#check @SE.StructuralExplainability.formulaClaim
#check @SE.StructuralExplainability.noEvidence
#check @SE.StructuralExplainability.undeterminedAt_of_neutralOn
#check @SE.StructuralExplainability.neutralOn_iff_undeterminedAt
#check @SE.StructuralExplainability.exists_undeterminedAt_atoms_and_not_neutralOn

/-- The vocabulary of every atom. -/
def all : Vocabulary Bool := MathlibMini.Set.ofPredicate fun _ => True

theorem mem_all (a : Bool) : a ∈ all := MathlibMini.Set.mem_ofPredicate_iff.mpr trivial

/-- A framework that says nothing. -/
def silent : MathlibMini.Set (Formula Bool) := MathlibMini.Set.ofPredicate fun _ => False

theorem neutralOn_silent : NeutralOn all silent :=
  fun u => ⟨u, fun _ hf => (MathlibMini.Set.mem_ofPredicate_iff.mp hf).elim, fun _ _ => Iff.rfl⟩

/-- Saying nothing leaves an atom undetermined. -/
example :
    undeterminedAt (frameworkWorlds silent) noEvidence (formulaClaim (Formula.atom true)) () :=
  undeterminedAt_of_neutralOn neutralOn_silent (mem_all true)
    ⟨fun _ => True, trivial⟩ ⟨fun _ => False, fun h => h⟩

/-- A framework that asserts one atom. -/
def asserts : MathlibMini.Set (Formula Bool) := {Formula.atom true}

/-- Asserting an atom settles it, so the framework is not neutral. -/
example : ¬ NeutralOn all asserts := by
  intro h
  obtain ⟨_, ⟨w, hw, _, hn⟩⟩ := undeterminedAt_of_neutralOn h (f := Formula.atom true)
    (mem_all true) ⟨fun _ => True, trivial⟩ ⟨fun _ => False, fun h => h⟩
  exact hn (hw _ (MathlibMini.Set.mem_singleton_iff.mpr rfl))

end SETest.StructuralExplainability.CommonGroundAssurability
