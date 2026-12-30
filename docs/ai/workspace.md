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

## Source and branches

- Repository: https://github.com/kelly0921/recruiting-season-accelerator-application
- Canonical branch: `main`, at `4fd1e906335ba9b3b4d0dc7fd855853a43f50bd7` when migrated.
- `backup/ai-workspace-2026-12-29` is the same commit, so nothing is stranded. There
  were no other branches, tags or pull requests.
- The November 23, 2026 handoff recorded this same `main` commit and no separate
  backup branch. Anything uncommitted on the original Windows PC was not checked.

## Checks run

Run on Linux on 2026-12-29 (2026-12-30 UTC), without credentials:

| Command | Node 22.24.0 / npm 10.9.9 | Node 22.16.0 / npm 10.9.2 |
| --- | --- | --- |
| `bash scripts/agent-setup.sh` | pass | pass |
| `bash scripts/agent-check.sh` | pass | pass |

The check covers 22 passing unit tests, the Vite build, 7 page routes and 4 static
files. Node 22.16.0 is the `.node-version` value used for hosted builds.

Not covered: page rendering in a browser, running Pages Functions, form submission,
D1, R2, real email, Cloudflare settings, the live site, and Windows or phones. The
tests use fake bindings and a fake email API. `vite preview` returns the app page
with status 200 for any unknown path, so a 200 alone proves little.

## Deployment

Cloudflare Pages is connected to this repository. Its documentation says a commit
message starting with `[CF-Pages-Skip]` skips the build. A default GitHub merge
message does not start with it, so a normal merge to `main` deploys production.

## Open point

`README.md` and `docs/cloudflare-launch-checklist.md` say production D1 was updated
through migration `0007`, while the checklist also says not to rerun `0001` to
`0009` and to run `0010` once. Confirm which of `0008` to `0010` are applied before
any database work. Production was not queried here.

## Continue from here

1. `git fetch origin`, then branch from `origin/main` in your own checkout.
2. Read `AGENTS.md`, then run `bash scripts/agent-setup.sh` and
   `bash scripts/agent-check.sh`. On Windows, use Git Bash.
3. The Fall 2026 application window has closed, so `/apply` shows its closed state.
   No product work is queued here; take the next task from Kelly.
