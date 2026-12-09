# Consolidated DevSecOps Security Summary

Assessment date: 2026-12-09

## Tools and versions

- Git 2.51.0
- Node.js 26.13.1
- npm 12.2.3
- Docker Engine 29.9.3
- Docker Compose 5.7.1
- Terraform 1.17.3
- Trivy 0.77.0
- Semgrep 1.186.0
- TruffleHog 3.99.6
- OWASP ZAP stable

## Implementation status

| Area | Status | Evidence | Findings |
|---|---|---|---|
| Docker Compose | Successfully executed | [Compose](../compose.yml) | Frontend, backend and MongoDB are healthy |
| GitHub Actions | Configured; remote execution pending | [security.yml](../.github/workflows/security.yml) | Workflow syntax requires a remote run |
| Semgrep | Executed locally | [semgrep-report.json](semgrep/semgrep-report.json) | 3 blocking findings: 1 ERROR, 2 WARNING |
| OWASP ZAP | Executed locally against hardened app | [zap-report.json](zap/zap-report.json) | 2 informational findings; 0 medium/high |
| TruffleHog | Executed locally | [trufflehog-report.json](trufflehog/trufflehog-report.json) | 0 verified/unknown findings |
| Trivy | Executed locally | [assessment-report.md](trivy/assessment-report.md) | 33 frontend, 308 backend, 2 filesystem vulnerabilities |
| Terraform | Initialized and validated locally | [validation.json](terraform/validation.json) | Valid, 0 errors, 0 warnings |

## Docker containerization

The final Compose stack was built and verified. MongoDB, backend and frontend
all reached healthy status. The API uses host port 5001 and the frontend uses
host port 5174 to avoid existing host port conflicts.

## Scanner findings

- Semgrep: 3 blocking findings in the application baseline.
- ZAP: 2 informational findings remain after security-header hardening.
- TruffleHog: no verified or unknown findings in the local Git-history scan.
- Trivy frontend: 33 vulnerability findings.
- Trivy backend: 308 vulnerability findings.
- Trivy filesystem: 2 vulnerability findings and 11 misconfiguration findings.

## Terraform inventory

- VPC: 1
- Subnets: 2
- Internet gateway: 1
- Route tables: 2
- Route-table associations: 2
- Security group: 1
- EC2 instance: 1
- IAM role: 1
- IAM policy: 1
- S3 bucket: 1
- S3 public-access block: 1
- Total: 14 resources

Validation was successful with `valid=true`, `error_count=0` and
`warning_count=0`. No AWS resources were provisioned.

## Identified risks

- Backend and frontend base/application packages contain numerous findings.
- Semgrep custom rules report unsafe field handling and unscoped update patterns.
- ZAP reports non-blocking informational baseline findings.
- Terraform includes explicit network settings that must be restricted before
  deployment, including a classroom SSH CIDR default.

## Remaining tasks

- Add `ZAP_JWT_SECRET` in GitHub Actions only if ZAP needs non-default test auth.
- Run and inspect the workflow remotely in GitHub Actions.
- Remediate or formally risk-accept Semgrep findings.
- Upgrade vulnerable dependencies/base images after compatibility assessment.
- Replace the Terraform example SSH CIDR with an approved administrative CIDR
  before provisioning.

## Report paths

- [Semgrep JSON](semgrep/semgrep-report.json)
- [Semgrep text](semgrep/semgrep-report.txt)
- [TruffleHog JSON](trufflehog/trufflehog-report.json)
- [ZAP HTML](zap/zap-report.html)
- [ZAP JSON](zap/zap-report.json)
- [ZAP Markdown](zap/zap-report.md)
- [Trivy assessment](trivy/assessment-report.md)
- [Terraform validation](terraform/validation.json)
