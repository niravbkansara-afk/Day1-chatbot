Security scan policy

Run the five security checks on pull requests targeting `main`. Require the five checks to pass before merging. A blocking finding fails its check. A warning appears in the scan log and allows the check to pass if there are no blocking findings or scanner errors.

| Check | Blocks | Warning only |
| --- | --- | --- |
| Secrets (Gitleaks) | Any detected secret | None |
| Python code (Bandit) | High severity | Medium and low severity |
| Python dependencies (Trivy) | Critical and high severity | Medium, low, and unknown severity |
| Dockerfile lint (Hadolint) | Errors | Warnings and lower levels |
| Container image (Trivy) | Critical and high severity | Medium, low, and unknown severity |

Apply the container image policy again to the exact image built for release, before publishing it. The release scan must report warning severities and block critical and high findings even when a fix is unavailable. Record unresolved high and critical findings in the risk register. Recording a finding does not override a failing check.

## Evidence for the assessment

1. Capture the pull request workflow summary with the five scan job names visible.
2. Capture the secret scan log showing a detected synthetic token and a failed step. Use only a made-up token and remove it before merging.
3. Capture a blocking finding with its severity and failed job. Capture a warning in the logs of a job that passed. A successful report step followed by a failed gate for the same finding is evidence that the finding blocks.
4. Save the workflow run link with the screenshots so reviewers can identify the pull request and commit.
