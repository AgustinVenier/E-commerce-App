---
name: user-story-backlog
description: Collaboratively create, refine, and maintain a product backlog of user stories organized by application module. Use when the user is exploring requirements, defining MVP scope, or writing or revising stories for this project.
---

# User Story Backlog

Help the user discover and shape a useful backlog, module by module. Coach through the decisions rather than inventing product requirements or returning a large unreviewed backlog.

## Grounding

- Read the root `AGENTS.md` and `docs/architecture/c4.md` before creating or changing this project's backlog.
- Treat items marked draft, proposed, undecided, or to be scoped as open questions, not approved requirements. Keep the backlog consistent with the MVP boundaries and service ownership already documented.
- Ask focused questions when a missing answer could change scope, user value, or acceptance criteria. Bundle closely related questions; otherwise make a clearly labeled, easy-to-correct assumption and continue.
- Work in English unless the user asks for another language.

## Collaborative workflow

1. Establish the target module, user/customer need, desired outcome, and MVP boundary. If unclear, help the user explore them with concise questions and examples.
2. Identify key user journeys, module boundaries, dependencies, and decisions that need the user's input. Do not silently resolve product or architecture choices.
3. Draft small, outcome-focused stories in the form: “As a [user], I want [capability], so that [benefit].” Prefer one independently understandable result per story. Put technical implementation constraints in notes or acceptance criteria rather than disguising tasks as user stories.
4. Add concise, observable acceptance criteria. Use Given/When/Then where it makes behavior clearer. Include important success, validation, and failure paths that are in scope. Separate implementation tasks, technical enablers, and research spikes from customer-facing stories; label each accurately.
5. Review drafts with the user for missing flows, ambiguity, overlap, dependencies, and out-of-scope work. Show unresolved questions and assumptions explicitly. Treat stories as drafts until the user accepts them.
6. Repeat for each module and check cross-module journeys so the backlog does not leave gaps or duplicate ownership. Respect priorities the user sets; otherwise mark priority as undecided.

## Backlog organization

When asked to save or maintain the project backlog, use `docs/product/backlog.md` unless the user specifies another location or an existing backlog already establishes a format. Organize it by module and keep each entry easy to discuss:

- Stable ID using a module prefix, such as `AUTH-001` or `CART-001`.
- Draft/accepted status, story statement, acceptance criteria, and any material dependency or open question.
- An `Out of scope` section for each story, listing excluded behavior and pointing to other stories when they own it. Keep exclusions consistent with the agreed MVP and mark undecided scope for review.
- Preserve accepted decisions when editing; propose changes for user review rather than silently rewriting their intent.

## Implementing a selected story

Backlog work does not itself authorize implementation. When the user selects a story and asks to implement it, first check that its acceptance criteria and material decisions are clear. Then deliver one complete vertical slice in this order:

1. **Database/data layer:** define or migrate the owning service's schema/storage and persistence behavior.
2. **Backend:** implement the domain behavior and API contract, including validation and error handling.
3. **Frontend:** connect the user interaction to the backend and present success, loading, and relevant error states.

Complete the whole story across all three layers before calling it done; do not stop at a schema, endpoint, or static UI. Preserve service data ownership, cover the acceptance criteria with the relevant checks, and keep changes within the selected story's scope. If a decision blocks a correct implementation, ask the user before choosing a materially different behavior.

Finish each backlog session with a short recap of accepted stories, draft stories, and the next useful question or module.
