# base-template-cli

An opinionated TypeScript starter for command-line tools and libraries.

This is a [GitHub template repository](https://docs.github.com/en/repositories/creating-and-managing-repositories/creating-a-repository-from-a-template). Use it as the starting point for new CLI / library projects.

## What's in it

- **Spec quartet** at the root: `CLAUDE.md` (agent covenant), `GOAL.md` (success criteria), `PLAN.md` (executable steps), `DESIGN.md` (UX + aesthetic — yes, even for CLIs).
- **TypeScript strict**, ES2022 target, declaration + sourcemaps.
- **Node ≥22**, pnpm, raw stdlib by default — add deps when justified.
- **Vitest** wired with one passing smoke test.
- **CI** that runs `tsc --noEmit`, `vitest run`, and a `scripts/check.sh` smoke test on every push.
- **CLI shape** in `bin/` with a `--json` flag stub for machine-readable output.
- **Optional Anthropic SDK** in deps — keep when AI is load-bearing, remove otherwise.

## Use

Create a new repo from this template:

```bash
gh repo create my-thing --template jmilinovich/base-template-cli --private --clone
cd my-thing
pnpm install
pnpm test
```

Then:
1. Replace `__PROJECT_NAME__` placeholders in `package.json`, `bin/`, and the spec quartet.
2. Fill in `DESIGN.md` with the project's aesthetic thesis.
3. Populate `GOAL.md` with what success looks like.
4. Use `PLAN.md` to break the work into agent-executable steps.

## Layout

```
.
├── CLAUDE.md           # agent covenant — workflow rules, commit cadence
├── GOAL.md             # success criteria (scoreable)
├── PLAN.md             # agent-executable steps
├── DESIGN.md           # voice, typography, color, motion, vocabulary
├── README.md           # this file (rewrite for your project)
├── CHANGELOG.md        # for published packages
├── bin/                # CLI entry points
├── src/                # library code
├── tests/              # vitest tests
├── scripts/            # check.sh and other shell helpers
├── .github/workflows/  # CI
├── package.json
├── tsconfig.json       # strict, ES2022
├── tsconfig.build.json # for npm publish builds
├── .env.example        # env schema (no values)
└── .gitignore
```

## License

MIT — see [LICENSE](LICENSE).
