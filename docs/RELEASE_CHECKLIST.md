# Release checklist

This checklist must be completed before creating a new release or tag.

---

## Versioning

- [ ] Version number updated in `PacletSource/PacletInfo.wl`
- [ ] Version number matches the intended release tag
- [ ] `CHANGELOG.md`, `CITATION.cff` and `.zenodo.json` updated
- [ ] `AFFILIATIONS.md`: a row for the new release; no affiliations in `README.md`, `CITATION.cff`, `.zenodo.json` or the release notes

---

## Build and installation

- [ ] `CheckPaclet` reports no issues on `PacletSource/ResourceDefinition.nb`
- [ ] `BuildPaclet` builds every documentation page without failures
- [ ] Local installation via `PacletInstall` succeeds
- [ ] ``Needs["EChanLopez`BorderedFJReduction`"]`` loads without messages
- [ ] ``Needs["BorderedFJReduction`"]`` (compatibility loader) loads without messages

---

## Code quality

- [ ] All public symbols have `::usage` and a reference page
- [ ] No temporary or debug code remains
- [ ] No absolute local paths remain in notebooks or sources

---

## Examples and tests

- [ ] `PacletSource/Tests/BorderedFJReduction.wlt` passes in a fresh kernel
- [ ] `Examples/BorderedFJReduction_Examples.nb` evaluates cleanly
- [ ] Every reference page evaluates without unexpected messages
- [ ] Every example gives its printed output, and its caption describes that output

---

## Repository state

- [ ] Working tree is clean (`git status`)
- [ ] Commit history is clear and descriptive
- [ ] No untracked or generated files are included

---

## Release

- [ ] Release tag created
- [ ] `.paclet` file attached to GitHub Release
- [ ] Release notes written

---

## Attribution (v0.2.x and later)

- [ ] `README.md`: contributions statement of v0.2.0 and later, with the 0.1.x contributions as historical record
- [ ] `PacletInfo.wl` and `ResourceDefinition.nb`: creators E. Chan-López and A. Martín-Ruiz only
- [ ] `.zenodo.json`: creator Ramón Eduardo Chan López, contributor José Alberto Martín Ruiz (`Researcher`)
- [ ] Authorship of the EPJ Plus article and of the gauge-chain preprint unchanged wherever they are cited

---

## Zenodo

Before the GitHub release is published:

- [ ] `.zenodo.json` is valid JSON in the root of the tagged commit (Zenodo ignores `CITATION.cff` when both files exist)
- [ ] The state of the repository in Zenodo, *Settings > GitHub*, is known: if it is enabled, publishing the release archives it immediately
- [ ] One route only is used: GitHub integration, or *New version* on the existing record; never both, and never a new upload

On the Zenodo record:

- [ ] Resource type Software, version equal to the release tag, license MIT, open access
- [ ] Creator and contributor as above, with their ORCID iDs
- [ ] Related works: doi:10.1140/epjp/s13360-026-08146-x and arXiv:2609.27966, both as *is supplement to*
- [ ] The record is a new version under the concept DOI 10.5281/zenodo.18362979

After publication:

- [ ] The version DOI resolves to the new release and the concept DOI resolves to the latest version
- [ ] Version DOI added to `README.md`, `CHANGELOG.md` and `CITATION.cff` in a commit after the tag (the tag is not moved)
- [ ] The table of equivalent versions in `README.md` lists the GitHub release and the version in the Wolfram Paclet Repository
