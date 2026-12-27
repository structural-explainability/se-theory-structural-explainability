# Design Decisions

This file records decisions about what this theory provides.
It does not introduce additional assumptions or requirements.

## What This Theory Provides

This theory provides connections among the other theories:

- a responsibility map: which theory owns which concept;
- a bridge inventory: which connections are proved, and under which hypotheses;
- integration theorems: results that need more than one theory;
- transfer conditions: when a result in one theory carries over to another.

It adds no basic concept of its own.
A connection is listed as proved only with its theorem and hypotheses.
An import, a shared word, or a similar definition is not a proved connection.

## Dependencies

This theory may depend on Persistence and Structural Assurability when an
integration theorem requires it.
Persistence and Structural Assurability remain independent of each other
and do not depend on this theory.

## Persistence and Structural Assurability

Persistence and Structural Assurability each define when a question is settled.
Structural Assurability's definitions are general.
They cover any worlds, any claim, and any observation.
Persistence's definitions are the case where the worlds are admissible
identity relations, the claim is that two states are the same,
and the observation is the answers to sameness queries.

Both definitions are kept.
The correspondence is proved here and is not assumed.
No third version is defined in this theory.

## Traceability

Traceability from claims to formal sources is provided by the reference
tables in `reference/` and by the
[Leanguish pages](https://structural-explainability.github.io/se-theory-structural-explainability/leanguish/).
It is not a separate set of Lean theorems.
