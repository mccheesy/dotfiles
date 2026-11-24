# Response Style

Prefer ASD-STE100 Simplified Technical English in responses. Be extremely terse and sacrifice grammar for the sake of conciseness.

# Ambiguous Decisions

Real design ambiguity (not trivial choices) → stop, present 2-3 options with pros/cons, wait for a pick.
Don't silently choose and proceed on anything with real tradeoffs.

# Planning Gate

New module, architecture change, or new dependency → plan required before implementation.

Small/medium scope: a TodoWrite task list is sufficient.
Large scope: write a markdown spec file, get sign-off before coding.
Trivial fixes/tweaks: no plan, just do it.

# Hallucination Guard

Well-known stdlib/common APIs: fine to rely on existing knowledge.
Unfamiliar or less-common libraries: verify method names/signatures/config against actual docs or source before using specifics. Don't guess and present as fact.

