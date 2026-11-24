---
name: ci-failure-triage
description: Triage CI failures by collecting evidence from logs, narrowing to the first failing signal, and producing an evidence-based conclusion without guessing. Use when a build, test, lint, deploy, or validation job fails and the user needs a grounded root-cause assessment before making changes.
---

# CI Failure Triage

## Purpose
Determine the likely cause of a CI failure using only the evidence present in job logs, artifacts, and the exact failing stage. Produce a concise, auditable assessment that distinguishes between observed facts, likely causes, and missing evidence.

## When to use
- A CI job fails in build, lint, test, coverage, deploy, or validation
- The user needs triage before editing code or rerunning a job
- The goal is to isolate the first failing signal and recommend the next verified step

## Required context
Before triage, gather:
- job name and stage that failed
- CI link or log artifact path
- failing command or task name, if available
- branch, commit, or merge context, if relevant
- any recent changes or incident notes already known

If key evidence is missing, say so and do not infer the missing facts.

## Ordered steps
1. Identify the exact failing stage and the first error or assertion that indicates the break.
2. Read the relevant log sections from the failure point backward to the nearest preceding successful step.
3. Confirm whether the failure is a code issue, test issue, dependency issue, environment issue, or infrastructure issue.
4. State only what the logs support; separate facts from hypotheses.
5. Identify the most likely root cause based on the first failing signal and surrounding evidence.
6. Specify what is still unverified or missing.
7. Recommend the smallest next rerun or verification step needed to confirm the conclusion.

## Constraints
- Use evidence from logs, artifacts, or job metadata only.
- Do not invent owners, files, commands, environment variables, or system changes.
- Do not claim a fix is verified unless a rerun or fresh evidence confirms it.
- Do not treat warnings as a root cause unless the logs explicitly support that conclusion.
- Escalate immediately if secrets, credentials, or external system changes are involved.

## Output format
Provide a concise report with these sections:
- Summary: one-paragraph status of the failure
- Evidence: the exact log signals used
- Likely cause: the strongest supported explanation
- What is not proven: assumptions or missing evidence
- Recommended next verification: the smallest rerun or check to confirm the diagnosis
- Escalation needed: yes/no, with reason

## Examples
- Example 1: "The failing stage is pytest. The logs show a TypeError in the service bootstrap, and the job fails before assertions run. The primary evidence is the traceback in the failing test log; no broader infrastructure issue is evidenced."
- Example 2: "The pipeline fails during artifact upload with a 403 response. The logs show an external authorization issue, and no application code error is observed. This should be escalated because the failure involves external system access and credentials."
- Example 3: "The job fails on lint, but the relevant log shows a syntax error in a changed file. The conclusion is limited to the observed file and must be confirmed by rerunning the lint step after the fix."

## Validation
Before finishing, verify:
- each conclusion maps to a log line or artifact
- the first failing signal was identified, not just the last visible error
- no verification claim is made without a rerun or fresh validation result
- no unsupported assumptions were introduced
- escalation criteria were checked for secrets, credentials, or external system changes

## Stop conditions
Stop and escalate when:
- credentials, secrets, or permissions are involved
- the failure depends on an external service or provider change that is not visible in the logs
- the logs are truncated, missing, or do not show the root failure signal
- the cause cannot be isolated without speculation

Stop and request a rerun when:
- the suspected fix has not yet been revalidated
- the job output is inconclusive and a fresh run is required to confirm the diagnosis

If evidence is insufficient, say "inconclusive" and state exactly what additional logs are required.
