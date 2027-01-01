# Changelog

## [1.2.0] - unreleased

### Changed
- Header comments in source code are now opt-in (default off); documentation always carries author and last-updated lines

## [1.1.0] - unreleased

Safety fixes.

### Fixed
- YAML files are no longer given a `---` frontmatter header, which broke them; headers also stay below `<?xml`, `<!DOCTYPE>` and `@charset`
- Every mode, including `init`, keeps existing files and lists what it will write before writing
- Commits stage only the files the skill wrote, after confirmation; `git add -A` removed
- `CLAUDE.md` / `GEMINI.md` import `AGENTS.md` with `@AGENTS.md` instead of a prose pointer that did not load it
- `agents/openai.yaml` follows the Codex schema
- Template and licence files in the skill end in `.txt`, so the package can be uploaded as text
- `install.ps1` works without `APPDATA`; `install.sh` works with bash 3.2

## [1.0.0] - 2026-11-14

Initial public release.

### Added
- `project-init` skill (`skills/project-init/`): `init`/`upgrade`/`full`/`lite` modes
- Templates: PRD, TRD, EXECUTED, AGENTS.md, README, .gitignore, LICENSE, docs/ 4-track KB (ai, technical, layman, non-technical)
- References: conventions spec + per-language header templates
- Claude Code marketplace/plugin manifests (`.claude-plugin/`), Gemini extension manifest, Codex `agents/openai.yaml`
- `scripts/install.ps1`, `scripts/install.sh`
- Docs: README, INSTALL (full per-tool matrix), CONTRIBUTING, AGENTS
- CI: SKILL.md frontmatter validation workflow

---
*Last-Updated: 2027-01-01T14:35:23+05:30 · Author: Mridun Gupta*
