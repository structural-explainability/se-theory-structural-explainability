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

This theory may depend on another theory when an integration theorem requires it.
Persistence and Structural Assurability remain independent of each other,
and no theory listed here depends on this one.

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

## Operational Identity and Structural Assurability

Operational Identity's judgments from observed values are also a case of
Structural Assurability's general definitions.
Here a world is an identity relation together with a value for every record,
and the observation is the values of the records that are looked at.

The values are treated as an observation of a world, not only as a constraint
on identity relations.
That is what allows a statement about every possible choice of records.

Both definitions are kept, for the same reason as above.

## Common Ground and Structural Assurability

Common Ground defines when a framework is neutral on a vocabulary.
Structural Assurability defines when a claim is undetermined.
Here the worlds are the valuations that satisfy a framework, the claim is that
a formula is true, and nothing is observed.

For a finite vocabulary and a satisfiable framework, the two correspond.
The correspondence is about every formula over the vocabulary, not only its atoms:
a framework can leave each atom undetermined and still rule out a combination.

Both definitions are kept, for the same reason as above.
"True under some valuation and false under another" is stated in full in each theorem,
so that this theory adds no concept of its own.
For infinite vocabularies, only the direction from neutral to undetermined is proved.

## Neutral Substrate and Structural Assurability

This connection follows from two results that were already proved:
Common Ground's `neutral_of_neutralOn` and this theory's `neutralOn_iff_undeterminedAt`.

The theorem does not assume that admissible frameworks are satisfiable.
Admissibility already requires consistency, and in Common Ground's logic
a consistent framework is satisfiable.

"Neutral" describes a substrate in Neutral Substrate, and a framework on a vocabulary
in Common Ground. Statements about these results say which one is meant.

The condition concerns every admissible framework and every formula over the vocabulary.
Do not cite it as necessary for a single substrate:
`exists_neutral_and_not_undeterminedAt` is a counterexample.

## Traceability

Traceability from claims to formal sources is provided by the reference
tables in `reference/` and by the
[Leanguish pages](https://structural-explainability.github.io/se-theory-structural-explainability/leanguish/).
It is not a separate set of Lean theorems.
