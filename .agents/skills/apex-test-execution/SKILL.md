---
name: apex-test-execution
description: Validate local Apex changes with Salesforce tests before committing, pushing, or deploying, including existing, new, and modified tests.
---

# Apex test execution

`sf apex test run` tests code already deployed to the org, not local changes. Validate local changes with a dry-run deployment that includes the changed source.

1. Ask the user to confirm the target org alias for this validation. Pass that exact alias with `-o`; never rely on the default org. If the user does not confirm an org, stop and report that validation was not run.
2. Identify the changes under validation, including staged, unstaged, untracked, and relevant committed branch changes. Include every changed Apex class and trigger, including test classes, plus changed metadata needed to compile and exercise them. Check that the selected source, directory, or manifest covers them all. If a deletion or dependency cannot be represented in the selected payload, report the gap and stop rather than claim validation.
3. Choose one source selector: `-m` for named components, `-d` for source directories or paths, or `-x` for a manifest. Do not mix selectors. Names passed with `-t` select tests; they do not add local test source to the deployment.
4. Choose `-l RunRelevantTests` for Salesforce's dependency-based selection, or `-l RunSpecifiedTests -t <test-class> ...` for known tests. Include all tests required by the task; a specified list does not discover other relevant tests. `RunRelevantTests` is beta and may be unavailable in the target org or CLI. If the requested test selection is unavailable, report it and agree on a viable selection before rerunning. Both levels enforce per-class and per-trigger coverage requirements for deployed Apex.
5. From the project directory, run only an `sf` command beginning `sf project deploy start --dry-run`. Set a suitable `-w` wait time and inspect the final deployment and test results. This skill authorizes no other `sf` commands.

Example:

```sh
sf project deploy start --dry-run -o <confirmed-org-alias> \
  -m ApexClass:MyApexClass ApexClass:MyApexClassTest \
  -l RunSpecifiedTests -t MyApexClassTest -w 60
```

Report the org, included metadata, test level, tests run, and final result. A failed deployment, test failure, coverage failure, CLI error, or job still pending is not a pass. If the command returns a job ID without a final result, report validation as pending; do not use an unauthorized `sf` report or resume command. If the source changes after validation, the result does not validate the new version.
