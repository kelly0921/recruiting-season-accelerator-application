# AI workspace notes

Shared by Claude (coordinator) and Codex (reviewer). Migration date: 2026-12-29
(America/Chicago). This repository is public: keep applicant, private program and
credential details out of this file.

## Migration plan

1. Work from `main`, on `chore/ai-workspace-2026-12-29`, without changing app code.
2. Add a short `AGENTS.md`, with `CLAUDE.md` importing it.
3. Add credential-free setup and check scripts around the existing npm lockfile,
   `node --test` suite and Vite build, plus a loopback-only serving check.
4. Run them, record the results here, and open one migration-only PR. No merge.

Out of scope: app code, dependencies, `package.json`, the lockfile, `.node-version`,
Pages Functions, D1 migrations, Cloudflare settings and existing branches.

## Research

- Agent instructions and runnable checks: https://code.claude.com/docs/en/best-practices
- `AGENTS.md` developer practice (operator-supplied reading, not re-read here):
  https://github.com/anthropics/claude-code/issues/995
- Frozen installs from the lockfile: https://docs.npmjs.com/cli/v11/commands/npm-ci/
- Vite builds to `dist`; `vite preview` is for local checks only:
  https://vite.dev/guide/static-deploy
- Pages previews every branch push by default:
  https://developers.cloudflare.com/pages/configuration/branch-build-controls/
- Skipping a Pages build with a commit message prefix:
  https://developers.cloudflare.com/pages/configuration/git-integration/github-integration/
