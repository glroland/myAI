---
name: spec-gap
description: Compare the codebase against the requirements in spec/ and generate an incremental implementation request describing the delta. Run after /spec-rationalize; its output feeds /spec-plan. Analysis only — writes spec/_work/implementation-request.md, never code.
---

# Gap Analysis: Specs vs. Codebase

Derive the *next increment of work* by diffing what the specs require against what the code actually does. The output is an implementation request — a requirements-level document, not a technical plan (that is /spec-plan's job).

## Preconditions

- If `spec/_work/rationalization.md` is missing, or any spec file is newer than it, warn the user that rationalization is stale and recommend running `/spec-rationalize` first. Proceed only if they say so.
- If the report lists unresolved **Conflicts**, stop — conflicting specs cannot be diffed against code meaningfully.

## Procedure

1. Read every `spec/*.md` (excluding `00_TEMPLATE.md` and `spec/_work/`).
2. Explore the codebase thoroughly: `Sources/`, `Tests/`, `Package.swift`, `Info.plist`, `Makefile`. Read the actual implementations — do not infer behavior from file names.
3. Classify every spec requirement into exactly one bucket:
   - **Missing** — required, no implementation exists.
   - **Divergent** — implemented, but behavior/values differ from the spec (cite file:line and quote the spec).
   - **Partial** — some acceptance criteria met, others not.
   - **Satisfied** — implemented as specified (list tersely; this is the baseline).
   - **Unspecified code** — behavior in the code no spec asks for. Flag it; the user decides whether to spec it or delete it (default assumption: the spec wins).
4. Scope the increment. Do NOT dump every gap into one request. Select a coherent, shippable slice — respect spec-declared milestones/dependencies (e.g., `spec/01_chat.md` §6), prefer the smallest slice that produces observable behavior, and put the rest in a "Deferred" section. If the user named a feature or spec file in the invocation args, scope to that.

## Output

Write `spec/_work/implementation-request.md`:

```markdown
# Implementation Request — <YYYY-MM-DD>: <increment title>
Derived from: <spec files + sections>   Baseline commit: <git rev-parse --short HEAD>

## Objective
<1–3 sentences: what the codebase will do after this increment that it doesn't now>

## Requirements in scope
<numbered IQ-1, IQ-2, … Each: the requirement (quoting/citing spec section),
current state (Missing/Divergent w/ file:line), and testable acceptance criteria>

## Divergences to correct
<current behavior vs. required behavior, with citations>

## Explicitly out of scope / Deferred
<remaining gaps, in suggested future-increment order>

## Unspecified code found
<code with no spec backing, and a recommendation each>
```

Then summarize to the user: the proposed increment in a few sentences, the bucket counts, and the recommendation to run `/spec-plan` next.

## Rules

- Never write or modify code or specs. The only file this skill writes is the implementation request.
- Every claim about the code must carry a `file:line` citation; every requirement must carry a spec section citation. Uncited claims are how drift sneaks in.
- Acceptance criteria must be checkable by building/running/testing the app — not "code exists".
