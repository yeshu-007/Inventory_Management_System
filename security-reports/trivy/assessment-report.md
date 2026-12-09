# A2 Container Vulnerability Assessment Report

## 1. Project and assessment details

- Project: Inventory Management System
- Assessment date: 2026-12-09
- Scanner: Trivy 0.77.0
- Cache: persistent Docker volume `trivy-cache`
- Base application: React/Vite frontend and Express/Node.js backend with MongoDB
- Scope: final frontend image, final backend image and project filesystem

## 2. Docker image details

- Frontend image: `ims-frontend:local`
- Frontend base: `node:22-bookworm-slim` build stage, `nginx:stable-alpine` runtime
- Backend image: `ims-backend:local`
- Backend base: `node:22-bookworm-slim`

## 3. Vulnerability summary

| Target | Critical | High | Medium | Low | Unknown | Total |
|---|---:|---:|---:|---:|---:|---:|
| Frontend image | 0 | 13 | 11 | 9 | 0 | 33 |
| Backend image | 3 | 59 | 130 | 100 | 16 | 308 |
| Project filesystem | 1 | 1 | 0 | 0 | 0 | 2 |

Counting methodology: only `Vulnerabilities` entries in actual Trivy JSON results
are counted. Secret and misconfiguration entries are reported separately.

## 4. Major findings

The backend image has 3 critical and 59 high vulnerabilities. The frontend
image has 13 high and 11 medium vulnerabilities. The project filesystem scan
reports 2 vulnerable dependency findings and 11 misconfiguration findings.
No raw secret values were found in the generated filesystem and TruffleHog
reports.

Complete package, CVE, installed/fixed-version and remediation data is in
[vulnerability-details.csv](vulnerability-details.csv).

## 5. Secret and misconfiguration findings

- Trivy filesystem secret findings: 0
- Trivy filesystem misconfiguration findings: 11
- TruffleHog verified/unknown findings: 0
- Trivy findings include both fixed and unfixed vulnerabilities; unfixed findings
  remain in the complete assessment and details CSV.

## 6. Recommended remediation

1. Upgrade backend and frontend base images and application dependencies only
   after compatibility testing.
2. Prioritize the 3 critical backend findings and all fixed HIGH findings.
3. Resolve filesystem misconfigurations, starting with exposed network and
   secret-handling risks.
4. Rebuild and rescan both images after dependency or base-image changes.
5. Restrict the Terraform SSH CIDR to an approved administrator address before
   any future deployment.

## 7. Assessment evidence

- [Frontend JSON](frontend.json)
- [Frontend text](frontend.txt)
- [Backend JSON](backend.json)
- [Backend text](backend.txt)
- [Filesystem JSON](filesystem.json)
- [Filesystem text](filesystem.txt)
- [Summary CSV](vulnerability-summary.csv)
- [Details CSV](vulnerability-details.csv)

## 8. Conclusion

The containerized application runs successfully, but vulnerability remediation
is not complete. Residual risks include vulnerable operating-system and
application packages, dependency findings and Terraform misconfiguration
findings. Validation does not guarantee deployment security.
