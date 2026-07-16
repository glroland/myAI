# Feature Specification: <Feature Name>

<!--
TEMPLATE — clone this file for each new feature definition. Do not edit the template itself.
  1. Copy to spec/NN_<feature-slug>.md (next number in sequence).
  2. Fill in every section; delete a section only if truly not applicable.
  3. Delete all template comments (like this one) from the copy.
  4. Run /spec-rationalize to check the new spec against the existing ones.
This file is excluded from the /spec-rationalize and /spec-gap skills by name.
-->

| | |
|---|---|
| **Status** | Draft \| Active \| Superseded by `spec/NN_….md` |
| **Depends on** | <other spec files this builds on, or "none"> |
| **Last updated** | <YYYY-MM-DD> |

## 1. Intent

<!-- 2–5 sentences: what this feature is, who uses it, and why it exists.
     State what the user can do after this ships that they cannot do today. -->

## 2. Requirements

<!-- The contract. Each requirement:
     - gets a stable ID (FR-1, FR-2, …) — never renumber, retire IDs instead
     - uses MUST / SHOULD / MAY deliberately (MUST = gap analysis treats absence as a defect)
     - is testable: someone must be able to observe whether the built app satisfies it
     - avoids implementation detail unless the implementation IS the requirement
       (platform constraints like "on-device only" belong here; variable names do not) -->

* **FR-1 (MUST):** <requirement>
* **FR-2 (MUST):** <requirement>
* **FR-3 (SHOULD):** <requirement>

### 2.1 Error & edge behavior

<!-- Undefined behavior here becomes a "Gap" finding in /spec-rationalize.
     Cover at least: permission denied, no network / API failure, empty state,
     and interaction with concurrently active features (recording, streaming, hidden sidebar). -->

* **FR-E1 (MUST):** <what happens when …>

## 3. UI / UX

<!-- Layout, alignment, visual states, transitions. Concrete values (widths, materials,
     alignment) are requirements; "e.g." examples are suggestions the implementer may vary. -->

## 4. Constraints

<!-- Only constraints specific to this feature. Do not restate CLAUDE.md rigid rules
     (no Dock icon, all-Spaces visibility, graceful permissions) — those always apply. -->

* <e.g., must run fully on-device; no new SPM dependencies; latency target>

## 5. Out of Scope

<!-- Explicit non-goals. This is what stops /spec-gap from inventing work.
     If a likely adjacent capability is deliberately excluded, say so here. -->

* <non-goal>

## 6. Acceptance Criteria

<!-- The demo script that proves the feature is done. Each criterion is a concrete,
     observable check ("hold Right Option → mic ring pulses within 100ms"), maps back
     to FR IDs, and is executable via `make test`, `make run`, or a described manual step. -->

1. <criterion> [FR-1]
2. <criterion> [FR-2, FR-E1]

## 7. Open Questions

<!-- Known unknowns. /spec-rationalize will surface these until resolved; resolve them
     by editing the requirements above and deleting the question. Empty is the goal. -->

* <question>
