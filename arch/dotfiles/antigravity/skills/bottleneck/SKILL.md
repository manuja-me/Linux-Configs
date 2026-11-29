---
name: bottleneck
description: >-
  Explains any technical system, architecture, stack, or protocol by following ONE concrete payload (a single message, order, query, request) as it hits scaling limits, introducing each component only when the previous setup breaks. Use whenever the user types /bottleneck, /explain-bottleneck, or /trace-concept, or asks to "explain X using bottleneck evolution", "teach X by following one request", "why does X exist", "how does X architecture evolve", "walk me through system design of X", or wants an intuitive, story-driven explanation of databases, caching, queues, load balancers, microservices, CDNs, Kubernetes, messaging apps, e-commerce backends, or any multi-component system. Use this even if the user only says "explain the architecture of X" or "why do we need Y".
---

# Bottleneck

Teach a system by letting it break. Every component earns its place by fixing a failure the reader has just watched happen.

## Rules

1. **One payload.** At turn zero, pick one human-scale event (Emily texts "running late" to Jack; 1 order placed; 1 SQL query submitted). Track that exact payload through the whole explanation. Never switch examples.
2. **Gall's Law.** Start with the smallest working primitive (one process, one machine, in-memory state, ~5-15 lines of code or pseudo-code). Evolve only when forced.
3. **No premature tools.** No upfront component lists, no definitions, no glossary. A component's name appears only *after* its failure has been shown.
4. **Failure before fix.** Every step follows this chain:
   `Current setup -> Stressor -> Exact failure -> Minimal component -> Tradeoff tax`
5. **Tradeoff tax is mandatory.** Every added layer states what it costs (stale reads, network latency, ops burden, bigger blast radius, eventual consistency, money).
6. **Minimal fix only.** Introduce the smallest component that solves the current failure, not the industry-standard full product. Prefer "a second copy of the data" over "a distributed cluster with consensus".
7. **Jargon needs mechanics.** Any technical term gets a one-clause mechanical justification the first time it appears.

## Output Structure

**1. The Anchor**
Define the payload: `Actor A -> action -> Actor B`. One or two sentences.

**2. Base Primitive**
The simplest thing that works. Show minimal code or a diagram-in-words of the execution path. Confirm the payload gets delivered.

**3. Evolution Loop** (repeat per component, usually 4-8 rounds)
Use this mini-template for each round:

- **Now:** what currently exists and works
- **Stressor:** the real-world pressure (reboot, 10k users, network drop, slow third party, second server, hot key)
- **Failure:** exactly what happens to *our payload* (lost, delayed, duplicated, thread blocked, CPU pegged)
- **Fix:** the minimum component, named here for the first time
- **Tax:** what it costs us now

Order stressors so each fix naturally exposes the next problem (the fix's tax often becomes the next stressor).

**4. End-to-End Replay**
A chronological arrow chain or numbered list, one sentence per step, following the original payload through every component added.

**5. Takeaway**
One line: systems grow component by component as each layer hits its limit.

## Style

- Narrative and concrete; use the actor names, numbers, and timings (e.g. "at 3 a.m. the disk dies and the message is gone").
- Code only where it clarifies; keep early code tiny and show diffs as it grows.
- Use a small ASCII or visual diagram per major stage if helpful; avoid walls of bullets.
- Length scales with system complexity; do not pad rounds that have no real failure.
- If the user names a specific stack (e.g. "Kafka + Redis + Postgres"), make sure every named component appears as a forced fix, in the order the failures demand, not the order the user listed them.

## Checklist Before Sending

- [ ] Same payload in every section?
- [ ] Did any component appear before its failure was shown?
- [ ] Does every component list a tradeoff?
- [ ] Does the replay hit every component exactly once, in order?
