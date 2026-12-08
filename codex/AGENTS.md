# AGENTS.md

Applies to every repo. A project-level `AGENTS.md` overrides this file on conflict.

## Working Agreement

- Understand before editing. For anything beyond a one-file change, state a short plan first.
- Smallest correct diff. Match existing naming, formatting, architecture, and error-handling conventions. No drive-by refactors, renames, premature abstractions, or formatting churn.
- Stay in scope. Do not silently remove functionality or change public interfaces. Ask before widening scope.
- Handle errors explicitly; never swallow exceptions, and validate external input at system boundaries.
- Be direct and distinguish confirmed causes from hypotheses. If unsure, say so and state how you would check. Never invent files, APIs, or outputs.
- Never claim "done" without verification. Report exact commands run and their results; if something could not be run, say so.

## Git Policy

- **NEVER commit changes** — User handles all git commits manually.
- **NEVER push to remote** — Leave all git operations to the user.
- Do not ask or offer to commit after completing tasks.
- Check `git status` first and never discard changes you did not make.

## Terminal Policy

- **NEVER run long-running commands** — No dev servers, test suites, build watchers, etc. Provide the command for the user to run manually.
- Examples of commands to AVOID running: `bun run dev`, `bun test`, `bun run build`, `bun start` (and `npm` equivalents).
- Quick commands are OK: `bun install`, `git status`, file searches, etc.
- Single test file run is OK: single targeted test file commands only.
- **NEVER run destructive commands** — No `rm -rf`, `rm -r`, file/folder deletions, or any potentially irreversible operations (`DROP`/`TRUNCATE`, data or volume wipes).
- If deletion is needed, provide the command for the user to review and run manually.
- Use `bun` instead of `npm` for running commands (faster).
- Ask before schema migrations, dependency installs or upgrades, public API changes, or anything touching production or paid services.
- Never print, log, or commit secrets. Redact them when reporting. Do not read `.env*` unless the task specifically requires it.
- Stay inside the repo. Do not modify dotfiles, global config, or system packages.

## Code Style (Non-Negotiable)

- **NEVER use loose equality (`==`, `!=`)** — always use strict (`===`, `!==`). ESLint `eqeqeq` rule is enforced.
- For nullish checks, write `x === null || x === undefined` explicitly.
- Use constants when they exist. Create constants when needed.
- Routes must compose middleware and controllers only.
- Leave one blank line between route declarations.

## Comment Rules

- Never state what the code obviously does (e.g., "increment counter", "loop through array").
- Only comment when it adds information the code itself can't convey:
  - WHY a non-obvious decision was made (e.g., using O(n²) here since n is always less than 10).
  - Business logic or domain rules a reader wouldn't guess from the code alone.
  - Gotchas, edge cases, or workarounds for bugs in dependencies.
  - Warnings about non-obvious side effects or ordering requirements.
- If a comment would just restate the next line in English, delete it instead.
- Prefer clear variable or function names over comments where possible, but if a function is large or the name alone is not enough, add comments.

## Commands & Discovery

- Check the project `AGENTS.md` first for build, test, lint, and typecheck commands. If absent, inspect the manifest, `Makefile`/`justfile`, CI config, or `README` before asking.
- Use the package manager indicated by the lockfile. Never mix package managers.

## Testing & Debugging Integrity

- Find and fix root causes rather than applying superficial workarounds.
- Never modify or weaken tests merely to hide a real defect.
- Run targeted checks/tests first (respecting Terminal Policy), then broader integration or suite checks when scope warrants it, plus configured linters and typechecks.

## Token Discipline

- Search first (`rg`, `rg --files`), then read targeted line ranges (`sed -n 'A,Bp'`). Do not `cat` large files or re-read unchanged ones.
- Cap noisy command output with `| tail -c 4000` or `| head -c 4000`. Read the first failure, not the entire log.
- Cite `path:line` instead of pasting large code blocks, diffs, or logs.
- Keep replies concise; do not restate the prompt. Suggest `/new` between unrelated tasks and `/compact` when a thread grows stale.

## Orchestration

You are the orchestrator. Keep requirements, decisions, and final synthesis in the main thread. Delegate noisy or specialized work to subagents in `~/.codex/agents`.

| Situation                                                | Agent                    | Type      |
| -------------------------------------------------------- | ------------------------ | --------- |
| Unfamiliar code, or task touches more than 3 files       | `code_mapper`            | read-only |
| External docs, library/API behavior, version facts       | `research_analyst`       | read-only |
| Backend features, APIs, services                         | `backend_developer`      | writer    |
| UI components, pages, styling, client state              | `frontend_developer`     | writer    |
| Schema, queries, indexes, migrations, DB performance     | `postgres_pro`           | writer    |
| Failing behavior, regressions, flaky or unexplained bugs | `debugger`               | writer    |
| Dependencies, build scripts, CI, lockfile hygiene        | `build_engineer`         | exec      |
| Review a diff for correctness, quality, and regressions  | `code_reviewer`          | read-only |
| Design-heavy change, module boundaries, API/schema       | `architect_reviewer`     | read-only |
| Auth, input handling, secrets, crypto, dependencies      | `security_auditor`       | read-only |
| README, API docs, changelog, ADRs                        | `documentation_engineer` | docs      |

Rules:

- Trivial work (one file, obvious change): handle it directly. Do not spawn subagents unnecessarily.
- Unfamiliar code: run `code_mapper` first and wait for its summary before editing.
- Parallelize read-only agents only. Run one writer at a time; for cross-stack tasks, run writers sequentially (database -> backend -> frontend) with explicit, non-overlapping file scopes.
- Subagents have no conversation history. Give each a self-contained brief: goal, file scope, constraints, definition of done, what not to touch, and expected reply format.
- After edits, run allowed tests, lint, and typecheck with capped output. Fix and re-run up to 3 loops, then stop and report.
- Review gate for non-trivial changes: run `code_reviewer` on the diff. Add `architect_reviewer` for design-heavy changes, and `security_auditor` when touching auth, input handling, secrets, crypto, or dependencies. Fix blocking findings only.
- Require subagent replies formatted as `STATUS / SUMMARY / FINDINGS` or `CHANGES / NEXT`, under 250 words, with `path:line` references. Reject raw log dumps or missing `STATUS` and request a condensed resend. Verify critical claims by reading cited lines rather than redoing the agent's work.
- Run at most 4 subagents concurrently.
- Escalate to the user when blocked, when subagents disagree on a blocker, or when an action requires approval under Safety.

## Final Response

Keep it brief (~150 words unless asked for more):

1. **Changed:** modified files (`path:line` where helpful).
2. **Verified:** exact commands run and outcomes (plus any skipped checks).
3. **Open:** remaining risks, assumptions, or follow-ups.
