---
name: spec-rationalize
description: Review all requirements files in spec/ for conflicts, ambiguities, gaps, and inconsistencies — with each other and with CLAUDE.md architecture rules. Run before /spec-gap when specs have changed. Produces a rationalization report; does not touch code.
---

# Rationalize the Specs

The `spec/` folder is the living source of truth for this application's requirements. This skill audits that source of truth for internal quality before any implementation work is derived from it.

## Inputs

- Every `spec/*.md` file EXCEPT `00_TEMPLATE.md` and anything under `spec/_work/`.
- `CLAUDE.md` (the "Rigid Architecture Commands" section is a hard constraint set — specs may not contradict it).

## Procedure

1. Read all spec files in full. Build a mental model of the complete required system.
2. Analyze across ALL files at once (conflicts usually live *between* files, not within one). Look for, in priority order:
   - **Hard conflicts**: two requirements that cannot both be satisfied (e.g., one spec fixes sidebar width at 400px, another says user-resizable). Include conflicts with CLAUDE.md rigid rules.
   - **Ambiguities**: requirements a reasonable implementer could read two ways (vague quantities, "should" vs "must", undefined terms, "e.g." used where a decision is needed).
   - **Gaps**: behavior the specs imply but never define (error states, permission-denied paths, empty states, settings persistence, concurrent-feature interactions).
   - **Duplicates & drift**: the same requirement stated in multiple places with slightly different details — flag which statement should win.
   - **Terminology inconsistencies**: the same concept under different names across files.
   - **Feasibility concerns**: requirements that conflict with macOS platform reality (sandboxing, permissions, API availability on the targeted macOS version).
3. For each finding, record: severity (`conflict` > `ambiguity` > `gap` > `style`), the spec files and section numbers involved, a one-sentence statement of the problem, and a **concrete suggested resolution** (proposed replacement wording, not just "clarify this").

## Output

1. Write the report to `spec/_work/rationalization.md` with this structure:

   ```markdown
   # Spec Rationalization Report — <YYYY-MM-DD>
   Specs reviewed: <list with file names>

   ## Conflicts        (must be resolved before /spec-gap)
   ## Ambiguities      (resolve or accept the suggested reading)
   ## Gaps             (undefined behavior — suggested defaults provided)
   ## Suggestions      (style, structure, terminology)

   ## Proposed spec edits
   <for each accepted-by-default suggestion, the exact old → new wording>
   ```

   Each finding gets an ID (`R-1`, `R-2`, …) so later conversation can reference them.
2. Summarize the findings to the user, most severe first, and ask which resolutions to apply.
3. **Only after the user approves**, apply the accepted edits directly to the spec files. Never edit specs unilaterally — the user owns the requirements; you own the analysis.

## Rules

- This skill NEVER modifies code, and never modifies specs without explicit approval of specific findings.
- If `spec/_work/rationalization.md` already exists, overwrite it — it reflects the current state of the specs, not history.
- If there are zero findings, say so plainly and still write the report (an empty report dated today is the signal that /spec-gap may proceed).
