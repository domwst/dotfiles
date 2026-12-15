---
name: ui-review
description: Run a UI/UX review panel in which every reviewer independently examines the full requested scope. Find reproducible interaction, motion, layout and workflow problems, verify coverage and prioritize fixes. Use for a review panel or a UI-review request.
---

# UI-review

## Prepare one baseline

Identify the product, the user's key journeys and the current revision, including uncommitted changes. Read the relevant design notes, tests and previous feedback. Translate earlier complaints into properties to check, such as a second click remaining safe, the same message staying in view, or a displayed choice matching what Enter will do. Mark intentional tradeoffs and previously resolved cases. Include a resolved case only if it regressed.

Prefer the project's local browser harness and synthetic accounts. Build once when feasible. Give the panel a consistent snapshot, how to run it and separate scratch directories. Use mocks for delayed replies, failed uploads, keyboards, host app navigation and data changes. Keep real credentials, conversations and production actions out of the review. A review alone authorizes no release or product edits.

## Give every reviewer the full scope

Make one inventory of the in-scope screens, components and end-to-end journeys. Include entry points, transitions between screens and how people return to their work. Give every reviewer the same inventory and baseline. Each reviewer should cover the entire inventory before spending remaining time on deeper probes. Let reviewers choose their own paths, test data and edge cases. Keep their findings private from one another until they finish.

Ask **each reviewer** to check all applicable dimensions across the inventory.

- Inspect layout, spacing, hierarchy, contrast, labels, light and dark themes, motion and reduced motion. Look at intermediate frames as well as settled states.
- Switch between pointer, keyboard and touch. Check focus, hover, selection, repeated activation, hit targets, assistive labels and accidental actions.
- Exercise narrow and wide layouts, scrolling, delayed content, resizing, virtual keyboards, safe areas, overlays and browser or host Back.
- Follow complete workflows. Check status consistency, search, filters, drafts, confirmations, cancellation, undo and restoration of reading position.
- Test empty, slow, failed and recovered states. Try changing views during a request and returning after data changes.

Require a compact coverage record for each inventory item. Distinguish exercised in the UI, inspected in code only and untested. Name the environments used and explain gaps. If a reviewer cannot finish, record where they stopped. A clean result is valid.

## Start the independent reviews

Use the panel and effort settings requested by the user. For an unspecified panel, read the [default roster](references/panel.md). Panel size, model names and effort settings affect dispatch only. Never assign components or review dimensions by model.

In T3 Code, use `orchestrator_capabilities` before the first `delegate_task` according to the host's discovery rules. Resolve provider, model and option IDs from the catalog. Disclose unavailable configurations without silently substituting models.

Use one async `delegate_task` per reviewer with role `review` and explicit target options. Follow the host's returned completion instructions. Send the same self-contained brief to each reviewer, including the absolute project path, scope, inventory, baseline, constraints, fixture commands, checks and reporting requirements. Give each a separate scratch directory. Require read-only review without project edits, deployment or further delegation.

Ask for each finding's severity, user impact, exact steps, expected and actual behavior, build and environment, evidence, file locations, a small fix and a regression check. Separate observation, code inference and design judgment. Ask for working cases that disprove plausible concerns.

## Verify and synthesize

Run a separate parent pass. Cross input methods and chain events that single-action tests miss. Try a slow completion after switching views, Back over a modal, two clicks at the same coordinates, a failed request followed by a different successful one, or a resize after a jump. Check light and dark themes, reduced motion and keyboard access where relevant. Measure actual focus, hit targets, visible bounds, selected values, requests and scroll offsets. Inspect intermediate frames as well as the final appearance.

Collect completed reviews using the host's delivery instructions. Verify the reviewers used the intended build and models. Compare their coverage records by inventory item. Check gaps yourself where possible and report anything still untested. Distinguish simulated devices from physical ones.

Deduplicate by cause and retain distinct reproduction paths. Record independent corroboration. Verify high-impact claims even when only one reviewer found them. Resolve conflicts using evidence and avoid recommending changes to deliberate behavior. Rank by user impact and reproducibility regardless of vote count.

Report the highest-impact issues first, especially unintended actions, lost work and blocked recovery. Include a short prioritized list with concrete next steps and enough evidence to reproduce each issue. Link a longer report when useful. Keep proposed changes distinct from verified fixes. Only implement or deploy within the user's explicit scope.
