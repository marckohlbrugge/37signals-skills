---
name: design-challenge-request
description: "Foundational: apply before designing or building a feature request, so you solve the real problem instead of the requested solution. Restate the problem, find the need behind the request, list assumptions, ask what happens if we don't build it, and argue against building it before agreeing to. Modeled on Linear's /linear-way skill. Use when a user, customer or issue asks for a new feature, field, setting, page or integration; when a request is phrased as a solution ('add X', 'we need a wiki'); or before starting design work on a new project."
---

# Challenge the request

**When:** first, before any design or code. Then shape the answer with `design-product-opinions`.

Feature requests usually arrive as solutions. Linear's designers treat design as a search, not a production pipeline: find the problem before drawing anything. Karri Saarinen built an AI skill (`/linear-way`) whose job is to argue against what's being asked. Example: a request for a wiki was reframed as "let context live where execution lives", and the answer was not to build a wiki.

## Steps

1. **Restate the problem in your own words**, separate from the proposed solution. Who has it, when, how often?
2. **Find the need behind it.** "Multiple assignees" might mean visibility, handoffs or credit. Reproduce the problem yourself if you can.
3. **Gather context, not opinions.** Quote users directly (link the conversation) instead of summarizing. Look at what the product already does that could cover it.
4. **List the assumptions** the request makes: about users, frequency, workflow.
5. **Ask: what happens if we don't build it?** If the answer is "not much", say so.
6. **Argue against it.** Give the strongest case for not building it, or for a smaller version.
7. **Decide the form before the details.** Is this a new entity, a property of an existing one, or a view? (Linear decided projects were their own entity, not a label or parent issue.)
8. **Cut scope to raise quality.** Prefer one part done exceptionally well over the whole thing done adequately. Write what "good" looks like before building.

## Output

A short note: problem (restated), need, assumptions, case against, recommendation (build / build smaller / don't build / solve differently), and what good looks like. When restating the problem draws pushback, stop and align on the problem before discussing solutions.
