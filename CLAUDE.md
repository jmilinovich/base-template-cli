# CLAUDE.md — `__PROJECT_NAME__`

This file is the covenant for any Claude agent working in this repo. Read it at the start of every session.

## Philosophy

- Momentum over perfection
- Opinions over options
- Doing over discussing
- Simple until it needs to be complex

## Don't

- Summarize what you just did — the diff is enough
- Ask for confirmation when the direction is clear
- "Improve" code you weren't asked to touch — every changed line traces to the requested work
- Ship without a check that proves the change works

## Commits as units of work

- Default to committing. When a logical piece of work is done, commit it immediately.
- Imperative mood: "Add X", "Fix Y" — not "Added", "Fixes"
- One logical unit per commit
- Body explains *why*, not *what*
- End with `Co-Authored-By: Claude <model> <noreply@anthropic.com>`
- Update CHANGELOG.md in-band for libraries

## Before any change, name the check

Every commit should have a check you could run to know it's done:
- A vitest assertion
- `scripts/check.sh` exits 0
- `tsc --noEmit` exits 0
- A curl that returns 200
- A screenshot that matches

Name the check first, then write the code that makes it true.

## Stack

- Runtime: Node ≥22
- Package manager: pnpm
- Language: TypeScript strict, ES2022
- Tests: vitest
- Module system: ESM by default

## Workflow

1. Read `GOAL.md`, `PLAN.md`, and `DESIGN.md` before starting work.
2. Mark a `PLAN.md` step in-progress, do the work, mark it complete.
3. Each step ends with a green check + a commit.
4. If the work changes the spec, update the relevant file *before* committing the code change.

## Source-of-truth discipline

- One writer per data store
- Git is the ledger
- Secrets live in `.env` (gitignored) or `~/.<appname>/`, never in code
- `.env.example` is the canonical schema; commit changes to it whenever a new env var is added

## When to grow

- Don't add a database before answering the [statelessness ladder](https://en.wikipedia.org/wiki/) — URL → cookie → Edge Config → DB → KV → Blob. Stop at the first "yes".
- Don't add a framework when stdlib does the job
- Don't add a wrapper around a single implementation
