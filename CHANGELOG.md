# Changelog

<!-- markdownlint-disable MD024 -->

All notable changes to this project will be documented in this file.

The format is based on **[Keep a Changelog](https://keepachangelog.com/en/1.1.0/)**
and this project adheres to **[Semantic Versioning](https://semver.org/spec/v2.0.0.html)**.

---

## [Unreleased]

### Added

- `NeutralSubstrateAssurability.lean`: if every admissible framework leaves
  undetermined every formula over a finite vocabulary that logic alone does not
  settle, then a substrate with satisfiable commitments over that vocabulary is
  neutral. The condition is exact for the vocabulary as a whole. It is not
  necessary for a single substrate, and undetermined atoms are not enough.

---

## [0.7.0] - 2026-12-29

### Added

- `CommonGroundAssurability.lean`: neutrality on a vocabulary in Common Ground
  corresponds to undetermined claims in Structural Assurability, for finite
  vocabularies and satisfiable frameworks. Leaving every atom undetermined is
  not enough for neutrality.
- Direct dependency on Common Ground v0.4.0.

### Changed

- The release procedure links to `CONTRIBUTING.md` in the organization's `.github`
  repository.

---

## [0.6.0] - 2026-12-29

### Changed

- Updated Neutral Substrate to v0.15.0, Identity Regimes to v0.11.0, Persistence
  to v0.11.0, Structural Assurability to v0.6.0, and Operational Identity to v0.4.0.
- Updated Lean to v4.37.1 in the library and `lint/`, with Batteries v4.37.0
  in `lint/`. Batteries has no v4.37.1 tag.
- The lint driver imports `Batteries.Linter` in place of the deprecated
  `Batteries.Tactic.Lint`, and no longer has a `module` header, which hid
  theorem proofs from the linters. The list of linters is unchanged. One of
  them, `unusedHavesSuffices`, finds nothing at present, because Batteries has
  turned its test off.
- Updated the shared project files with `pup-up`.
- Docs deployment calls one shared workflow in the organization's `.github`
  repository. It uses no caches, so that old files are never published.
- The release procedure links to the one that every theory shares. Releases no
  longer wait for the docs deployment.

---

## [0.5.0] - 2026-12-27

### Added

- `PersistenceAssurability.lean`: the first integration theorems.
  Settlement of a sameness claim in Persistence is claim resolution in
  Structural Assurability, for admissible identity relations and answers to
  sameness queries. The required, forbidden, and undetermined judgments
  correspond as well, for consistent commitments.
- `OperationalIdentityAssurability.lean`: Operational Identity's judgments from
  observed values (sameness settled, distinctness settled, open, inconsistent)
  correspond to Structural Assurability's judgments at that observation.
  Looking at any chosen records is guaranteed to resolve a sameness claim
  exactly when the commitments do not leave it undetermined.
- Direct dependencies on Persistence v0.10.0, Structural Assurability v0.5.0,
  and Operational Identity v0.2.0.
- Reference tables for the theorems and the translations they use.
- `DECISIONS.md`.

### Fixed

- Documentation site: the Lean API build includes each theory this one depends on.
- `README.md`: the documentation badge, the import, the repository to clone,
  and the setup commands.
- `docs/en/index.md`: the link to `DECISIONS.md`, which did not exist,
  and the public import.
- `CHANGELOG.md`: removed the link to a v0.1.0 release, which was never tagged.

---

## [0.4.0] - 2026-12-27

### Added

- Leanguish pages on the documentation site, one for each Lean file,
  updated after every push.
- Introduction for the Leanguish pages, in `reference/leanguish.toml`.

### Changed

- Uses Neutral Substrate v0.14.0 and Identity Regimes v0.10.0.

### Planned

- Investigate conditional integration of Identity Regimes with
  Transformation–Persistence.
  - Establish explicit correspondences between identity-regime
    transformation families and Transformation operators.
  - Reuse classification-lifting and observational results from
    Transformation–Persistence where their hypotheses apply.
  - State required identity criteria, field granularity,
    applicability conditions, and continuation warrants.
  - Establish conditional cross-theory results without assuming
    that matching classification labels imply semantic agreement.
  - Evaluate the resulting models against concrete transformation
    cases before making scientific adequacy claims.

---

## [0.3.0] - 2026-12-24

### Changed

- Update supporting files.
- Moved to the SE module layout. The public root is
  `SE.StructuralExplainability`, which re-exports the Neutral Substrate
  and Identity Regimes surfaces and declares no symbols of its own.
- Removed the pre-module sources, tests, and reference registries,
  which no longer matched the current Neutral Substrate and
  Identity Regimes APIs. The integration surface is pending.

### Fixed

- Documentation site: quoted the page title so the site builds.
- Lean API documentation: made the shared `SE` modules visible to doc-gen4.

---

## [0.2.1] - 2026-10-30

### Updated

- Updated the Lean toolchain (see `lean-toolchain`).
- `rel.ps1`: added `lake clean`, `CITATION.cff` validation, and Markdown lint.
- `ci-lean.yml`: added `CITATION.cff` validation, SE manifest validation,
  Markdown lint, and cancellation of superseded runs on the same branch.
- `leanchecker` and the axiom audit are skipped in this repo because it
  depends on other SE theory packages. A source scan for `axiom`
  declarations and `native_decide` runs instead.
- Updated license notice.
- Added headers to Lean files.

---

## [0.2.0] - 2026-05-02

### Added

- `reference/se-theorems.toml` entries for `composable_of_neutral` and
  `integrated_of_composable` (previously absent; source in `Theorems.lean`).
- `reference/se-theorems.toml` entries for `emptyOntology_neutral`,
  `oblContext_composable`, and `oblContext_integrated` (moved from witnesses;
  Lean `theorem` declarations, not `def` witness objects).
- `cite_id` fields for all SE reference artifacts:
  `SE.TYPE.*`, `SE.PRED.*`, `SE.WIT.*`, `SE.THM.*` naming scheme.

### Changed

- `lean_surface.py`: moved `emptyOntology_neutral`, `oblContext_composable`,
  and `oblContext_integrated` from `SURFACE_WITNESSES` to `SURFACE_THEOREMS`.
  `SURFACE_WITNESSES` now contains only Lean `def` declarations.
  Added witness-vs-theorem convention note to module docstring.
- `reference/se-witnesses.toml`: removed `emptyOntology_neutral`
  (Lean `theorem`, not `def`; registered in `se-theorems.toml`).
- `reference.py`: extended `all_lean_by_name` scan to cover all `.lean` files
  under the namespace root recursively. Previously only declared `source_modules`
  were scanned, causing false orphan warnings for symbols defined in `Witness.lean`.
  Symbols in `Witness.lean` are now correctly identified as kind-mismatches
  rather than orphans when registered under the wrong artifact section.

---

## [0.1.0] - 2026-5-01

### Added

- Added `reference.py` for checking and scaffolding. Runs; needs a bit of tuning.
- Added `reference/` artifacts for the public theory surface.
- Added `reference/index.toml` to declare machine-readable reference artifacts.
- Added reference validation for:
  - `reference/index.toml` structure.
  - declared artifact paths.
  - declared artifact formats.
  - Lean public surface coverage.
- Added `lean_surface.py` to mirror the exported symbols from `Surface.lean`.
- Added `paths.py` for repository path helpers used by reference validation.
- Added `proof-registry.json` as the Lean-generated proof metadata artifact.

### Changed

- Extended repository validation to include the `reference/` artifact surface.
- Updated validation output to show each reference validation step explicitly.

---

### Notes

- Establishes formal contract as the root dependency for the SE ecosystem.
- Lean definitions are the authoritative source of contract structure.
- Exported artifacts are generated and must not be manually edited.
- Proof surface is partial; theorem statuses are initially marked as pending.

---

## Notes on versioning and releases

- We use **SemVer**:
  - **MAJOR** - breaking changes
  - **MINOR** - backward-compatible additions
  - **PATCH** - fixes, documentation, tooling
- Versions are driven by git tags.
- Tag `vX.Y.Z` to release.
- During `0.x` development, breaking formal-surface changes
  may occur in a **MINOR** release.

## Release Procedure (Required)

Every theory uses the same steps, so they are kept in one place:
[Release Procedure](https://github.com/structural-explainability/.github/blob/main/CONTRIBUTING.md#release-procedure-maintainers).

## Only As Needed (delete a tag)

```shell
git tag -d vX.Y.Z
git push origin :refs/tags/vX.Y.Z
```

## Links

[Unreleased]: https://github.com/structural-explainability/se-theory-structural-explainability/compare/v0.7.0...HEAD
[0.7.0]: https://github.com/structural-explainability/se-theory-structural-explainability/releases/tag/v0.7.0
[0.6.0]: https://github.com/structural-explainability/se-theory-structural-explainability/releases/tag/v0.6.0
[0.5.0]: https://github.com/structural-explainability/se-theory-structural-explainability/releases/tag/v0.5.0
[0.4.0]: https://github.com/structural-explainability/se-theory-structural-explainability/releases/tag/v0.4.0
[0.3.0]: https://github.com/structural-explainability/se-theory-structural-explainability/releases/tag/v0.3.0
[0.2.0]: https://github.com/structural-explainability/se-theory-structural-explainability/releases/tag/v0.2.0
