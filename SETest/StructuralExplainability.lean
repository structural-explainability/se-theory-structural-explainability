/-
Copyright (c) 2026 Denise M. Case. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Denise M. Case
-/
module -- shake: keep-all

import SE.StructuralExplainability
import SETest.StructuralExplainability.CommonGroundAssurability
import SETest.StructuralExplainability.NeutralSubstrateAssurability
import SETest.StructuralExplainability.OperationalIdentityAssurability
import SETest.StructuralExplainability.PersistenceAssurability

/-!
# Structural Explainability Tests

Checks that the public root module resolves the upstream
Neutral Substrate and Identity Regimes surfaces.
-/

#check @SE.NeutralSubstrate.Neutrality.Neutral
#check @SE.IdentityRegimes.RegimeProfile
#check @SE.IdentityRegimes.regime_application_admissible_of_neutral
