---
name: spec-implement
description: Execute spec/_work/implementation-plan.md step by step — write the code, run build and tests, verify acceptance criteria, and archive the completed pipeline artifacts. The only skill in the spec workflow that modifies code.
---

# Implement the Plan

Execute the current technical plan exactly. The thinking already happened in /spec-rationalize → /spec-gap → /spec-plan; this skill's job is faithful execution and verification, not redesign.

## Preconditions

- `spec/_work/implementation-plan.md` and `spec/_work/implementation-request.md` must both exist; stop and point to the missing skill otherwise.
- Run `git status`. If the working tree is dirty, show the user what's uncommitted and confirm before mixing new work into it.

## Procedure

1. Read the plan and the request in full. The request's acceptance criteria are the definition of done; the plan's steps are the route.
2. Execute steps strictly in order. For each step:
   - Read every file before modifying it. Match existing style, naming, and comment density.
   - Make the change, then run the step's verification (`make build` at minimum).
   - Mark the step's checkboxes done (`- [x]`) in `implementation-plan.md` as you go — the plan file is the resumable progress record if the session dies mid-increment.
   - If a step fails: fix within the step's intent. If the fix would contradict a plan decision (D-n) or a spec, STOP and report — do not silently reroute the architecture. Note any small approved deviation in the plan file under the step.
3. Honor the standing constraints while coding (they override convenience): `LSUIElement` stays active; sidebar window keeps `.canJoinAllSpaces` and `.fullScreenAuxiliary`; mic/speech permissions via graceful async handling (no first-launch crash); Swift 6 concurrency-clean; SPM-only dependencies.
4. When all steps are done, verify the increment as a whole:
   - `make build` and `make test` pass.
   - Walk the request's acceptance criteria (IQ-n) one by one; record pass/fail evidence. Criteria that need a live run: use `make run` where practical, otherwise list them for the user as manual checks with exact steps.
5. Close out:
   - Append a `## Completion — <YYYY-MM-DD>` section to the plan: what shipped, acceptance-criteria results, deviations, manual checks remaining.
   - Archive the cycle: move `implementation-request.md`, `implementation-plan.md`, and `rationalization.md` (if present) into `spec/_work/archive/<YYYY-MM-DD>-<increment-slug>/`, leaving `spec/_work/` clean for the next cycle.
   - If implementation legitimately revealed a spec being wrong or incomplete, do NOT edit the spec — report it as input for the next `/spec-rationalize`.

## Report

Tell the user: what was implemented (mapped to IQ-n IDs), build/test results verbatim where they matter, acceptance criteria status, any deviations from the plan, and remaining manual verification steps. Offer to commit, but only commit if asked.

## Rules

- Never implement beyond the plan's scope, even if adjacent gaps are visible — those belong to the next /spec-gap cycle.
- Never mark an acceptance criterion passed without having observed it pass.
- Specs stay untouched: in this workflow, code follows specs, never the reverse.
