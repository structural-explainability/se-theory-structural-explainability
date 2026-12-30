# SE Theory: Structural Explainability

> Lean 4 formalization of the Structural Explainability
> integration layer.

This repository investigates formal integration among
structural substrate conditions, identity regimes,
traceability, and related structural properties.

Lean source files are authoritative for formal definitions,
predicates, assumptions, theorems, and proof obligations.

- [Leanguish Readings](https://structural-explainability.github.io/se-theory-structural-explainability/leanguish/)
- [GitHub Repository](https://github.com/structural-explainability/se-theory-structural-explainability)
- [Research Doubts and Open Questions](https://github.com/structural-explainability/se-theory-structural-explainability/blob/main/DOUBTS.md)
- [Research Decisions](https://github.com/structural-explainability/se-theory-structural-explainability/blob/main/DECISIONS.md)

## Structural Explainability

The integration theory studies how separately defined
structural and identity-related commitments can be
combined within formal contexts.

It characterizes relationships among the supplied structures
and the conditions under which integration claims hold.

Formal integration does not independently establish
the scientific adequacy of the underlying identity criteria,
referential assumptions, or their application to real-world systems.

## Persistence and Structural Assurability

Persistence studies what commitments require about whether two states are the same.
Structural Assurability studies when evidence resolves a claim.
The theorems in `SE.StructuralExplainability.PersistenceAssurability` connect them.

- Queries guarantee settlement of whether two states are the same exactly when
  their answers resolve that claim.
- For consistent commitments, required, forbidden, and undetermined correspond to
  decided true, decided false, and undetermined.
- When the commitments leave sameness open, answers resolve it exactly when some
  query joins the two states.

These results assume that queries are fixed in advance and that answers are complete and truthful.
The last result places no limit on the number of individuals.

## Operational Identity and Structural Assurability

Operational Identity studies what the observed values of records establish about
which records are the same.
The theorems in `SE.StructuralExplainability.OperationalIdentityAssurability` connect it
with Structural Assurability.

- Sameness settled, distinctness settled, and open correspond to
  decided true, decided false, and undetermined at the observed values.
- Looking at the values of any chosen records is guaranteed to resolve sameness
  exactly when the commitments do not leave it undetermined.
  The choice of records makes no difference.

A particular observation may still settle the claim:
an observed difference can establish that two records are distinct.

These results assume that identical records have equal values.
They do not assume that matching values imply identity,
and they place no limit on the number of individuals.
Under other assumptions the limit may not hold.

## Common Ground and Structural Assurability

Common Ground studies when a framework is neutral on a vocabulary.
A neutral framework permits every valuation of that vocabulary.
The theorems in `SE.StructuralExplainability.CommonGroundAssurability` connect it
with Structural Assurability.

- A framework that is neutral on a vocabulary leaves undetermined every formula
  over that vocabulary that logic alone does not settle.
- For a finite vocabulary and a satisfiable framework, that is exactly what
  neutrality means.
- Leaving each single claim undetermined is not enough.
  A framework that says only "not both A and B" leaves A undetermined and B undetermined,
  but it is not neutral.

These results hold for classical propositional logic.
They concern what a framework settles before any evidence is observed.

## Neutral Substrate and Structural Assurability

Neutral Substrate studies when a substrate is neutral relative to its admissible frameworks.
That is a different notion from a framework that is neutral on a vocabulary.
The theorems in `SE.StructuralExplainability.NeutralSubstrateAssurability` connect
undetermined claims with a neutral substrate, for a finite vocabulary.

- If every admissible framework leaves undetermined every formula over the vocabulary
  that logic alone does not settle, then a substrate with satisfiable commitments
  over that vocabulary is neutral.
- The condition is exact for the vocabulary as a whole: it holds exactly when
  every such substrate is neutral.
- It is not necessary for one substrate. A substrate that says "A or B" is neutral
  relative to a framework that says A.
- Leaving each atom undetermined is not enough.

## Scope

Repository scope is defined in `SE_MANIFEST.toml`.

## Exclusions

Repository exclusions are defined in `SE_MANIFEST.toml`.

## Import

```lean
import SE.StructuralExplainability
```
