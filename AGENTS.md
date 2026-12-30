# Agent instructions

Public program site and application portal: React/Vite frontend in `src/`, Cloudflare
Pages Functions in `functions/`, D1 SQL in `migrations/`. Read `README.md` for the
product and `docs/ai/workspace.md` for the current source, checks and next step.

## Commands

- Setup: `bash scripts/agent-setup.sh` (frozen `npm ci`, no credentials)
- All checks: `bash scripts/agent-check.sh` (tests, build, local serving check)
- Dev server: `npm run dev`

## Boundaries

- Never submit the live or preview forms, send email, or open applicant records,
  resumes, D1 data or R2 objects. Use the mocked tests instead.
- Do not run migrations against a remote database, change Cloudflare settings or
  deploy unless Kelly asks for that step.
- This repository is public. Keep secrets, applicant data and private program links
  out of code, docs, commits and PRs.
- Cloudflare Pages builds from Git: a push to `main` deploys production, and a branch
  push can publish a preview. For changes that should not deploy, start every commit
  message, including the merge commit, with `[CF-Pages-Skip]`.
- `.node-version` affects hosted builds. Leave it, the lockfile and dependencies
  alone unless the task is about them.

## Working together

- One writer per branch. Branch from `main`; leave `backup/*` branches untouched.
- Report the commands run, their results and the full commit SHA. Update
  `docs/ai/workspace.md` when the continuation point changes.
