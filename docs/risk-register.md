# Security risk register

Source: PR container image scan, January 2, 2027.
Affected component: pip 25.0.1 in the Alpine container image.

| Finding | Severity | Decision | Reason | Owner | Review date |
| --- | --- | --- | --- | --- | --- |
| CVE-2025-8869 (pip) | Medium | Defer and plan upgrade | Trivy lists 25.3 as fixed. Validate the pip upgrade and rescan. | UGUP | 2027-01-16 |
| CVE-2026-13346 (pip) | Medium | Defer and plan upgrade | Trivy lists 26.2.0 as fixed. Validate the pip upgrade and rescan. | UGUP | 2027-01-16 |
| CVE-2026-3219 (pip) | Medium | Defer and plan upgrade | Trivy lists 26.1 as fixed. Validate the pip upgrade and rescan. | UGUP | 2027-01-16 |
| CVE-2026-6357 (pip) | Medium | Monitor | The scan did not show a fixed version. Check for an update at review. | UGUP | 2027-01-16 |
| CVE-2026-8643 (pip) | Medium | Defer and plan upgrade | Trivy lists 26.1.2 as fixed. Validate the pip upgrade and rescan. | UGUP | 2027-01-16 |
| CVE-2026-1703 (pip) | Low | Defer and plan upgrade | Trivy lists 26.0 as fixed. Include it in the pip upgrade and rescan. | UGUP | 2027-01-16 |
