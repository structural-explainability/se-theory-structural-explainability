/-
Copyright (c) 2026 Denise M. Case. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Denise M. Case
-/
module -- shake: keep-all

public import SE.NeutralSubstrate
public import SE.IdentityRegimes
public import SE.StructuralExplainability.CommonGroundAssurability
public import SE.StructuralExplainability.NeutralSubstrateAssurability
public import SE.StructuralExplainability.OperationalIdentityAssurability
public import SE.StructuralExplainability.PersistenceAssurability

/-!
# SE Theory: Structural Explainability

Public root module for the Structural Explainability theory.

This module re-exports the Neutral Substrate and Identity Regimes
public surfaces on which the theory depends, and the theory's own
integration theorems.

`PersistenceAssurability` connects Persistence and Structural Assurability.
`OperationalIdentityAssurability` connects Operational Identity and
Structural Assurability.
`CommonGroundAssurability` connects Common Ground and Structural Assurability.
`NeutralSubstrateAssurability` connects Neutral Substrate and Structural Assurability.
-/
