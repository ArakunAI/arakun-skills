---
name: plan
description: Use when a task is large, unclear or touches several parts of the codebase, before writing code ("plan this", "how should we build", "design", "spec") - to settle what to build, pick an approach and write a plan.
---

# plan: decide before building

The output is an approach the user approved and a plan someone else could build from.

## Steps

1. **Understand what is wanted and why.** Read the issue and what it links. Ask the
   user only what the request and the code don't answer, one question at a time, each
   with your recommended answer.

2. **Read what it touches.** The code paths (the `explore` skill), the project's rules
   (`AGENTS.md`, `CLAUDE.md`, `CONTRIBUTING.md`), its glossary or domain words if it has
   one, and earlier decisions and plans for that area. Say when the request contradicts
   a recorded decision instead of quietly overriding it.

3. **List the constraints** the design has to meet. Check each; skip what doesn't apply:
   - **Where code lives:** package boundaries, shared code, what may depend on what.
   - **Platforms and runtimes:** operating systems, browsers, versions supported.
   - **Compatibility:** public APIs, CLI flags, config keys, stored data, migrations.
   - **Optional parts:** feature flags, build tags, plugins.
   - **Licenses:** new dependencies (the `deps` skill), license boundaries in the repo.
   - **Interface:** a new screen or flow gets its states from `design-ui`, its words
     from `ui-copy`.
   - **Security and privacy:** new network calls, stored personal data, secrets.
   - **Docs:** what a user or contributor reads that will change (the `docs` skill).

4. **Lay out two or three approaches**, with what each trades off (effort, risk, what
   it rules out later), and recommend one. The user picks.

5. **Write it down** where the project keeps such things. Look first:

   ```sh
   ls docs/adr docs/decisions docs/specs docs/plans docs/rfcs rfcs 2>/dev/null
   ```

   Use what exists, in its format. With nothing there, ask the user; with no answer,
   use `docs/plans/YYYY-MM-DD-<topic>.md`. The plan is small steps, each with the
   files it touches, the test that proves it, and the check to run. A lasting decision
   also gets a decision record, if the project keeps them.

6. **Size it.** One pull request: one issue. Several: a parent issue (or project) with
   one issue per pull request, stacked (`stack`) where a step needs an earlier one.

Done when the user approved the approach and the plan exists. Then build with `lfg`,
or step by step with `tdd`. With nobody to approve (a background run), write the plan,
mark it "not approved yet", and stop.
