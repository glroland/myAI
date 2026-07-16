---
name: spec-plan
description: Turn spec/_work/implementation-request.md into a concrete technical implementation plan (files, steps, tests, verification). Run after /spec-gap; its output feeds /spec-implement. Writes spec/_work/implementation-plan.md, never code.
---

# Technical Plan for the Current Implementation Request

Translate the requirements-level implementation request into an executable engineering plan. The plan must be specific enough that /spec-implement (possibly in a fresh session with no memory of this one) can execute it without re-deriving decisions.

## Preconditions

- `spec/_work/implementation-request.md` must exist. If missing, tell the user to run `/spec-gap` first and stop.
- Skim the spec sections it cites to confirm the request still matches the specs (specs may have changed since). If they disagree, stop and recommend re-running `/spec-gap`.

## Procedure

1. Read the implementation request in full, then read every source file it cites plus any file the changes will touch. Understand existing patterns (actor usage, SwiftUI/AppKit boundary, how the window is constructed) — the plan must extend them, not fight them.
2. Make the architecture decisions the request leaves open. For each decision record: the choice, one line of why, and the alternative rejected. Constraints that always win:
   - CLAUDE.md Rigid Architecture Commands (`LSUIElement`, `.canJoinAllSpaces` + `.fullScreenAuxiliary`, graceful async permission handling).
   - Swift 6 strict concurrency (plan actor isolation up front, not as a fix-up).
   - Dependencies only via SPM; OpenAI via native `URLSession` streaming — no AI wrapper libraries.
3. Break the work into ordered steps. Each step: compiles on its own where feasible, names exact files (create vs. modify), describes the change at signature/structure level (key types, functions, isolation), and maps back to the request's IQ-n requirement IDs. Small enough that a failed step is cheap to retry.
4. Plan verification per step and for the whole increment:
   - Build: `make build` — Test: `make test` (SPM via Makefile; the scratch path is `target/`).
   - New logic gets tests in `Tests/myAITests/` where testable without a live mic/API; say explicitly what can only be verified by running the app (`make run`) and how.
5. List risks: permission prompts, APIs needing entitlements/Info.plist keys, macOS 14 availability, anything needing a live external service.

## Output

Write `spec/_work/implementation-plan.md`:

```markdown
# Implementation Plan — <YYYY-MM-DD>: <increment title>
Implements: spec/_work/implementation-request.md (<its date/title>)

## Decisions
<D-1, D-2, …: choice, why, rejected alternative>

## Steps
### Step 1: <name>   [IQ-…]
- [ ] Files: <exact paths, create/modify>
- [ ] Change: <structure-level description>
- [ ] Verify: <command or manual check>
<repeat>

## Test plan
<test cases → Tests/myAITests/…, plus manual verification script for run-only behavior>

## Risks & mitigations
```

Then give the user a short prose summary of the approach and key decisions, and note that `/spec-implement` executes it.

## Rules

- Never write or modify code, specs, or the implementation request. The only file this skill writes is the plan.
- Do not invent requirements: if the plan needs something the request doesn't cover, either flag it as a decision (D-n) or send the user back to /spec-gap.
- Prefer boring plans: smallest diff that satisfies the acceptance criteria, following existing code style.
