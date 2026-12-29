# DevSecOps Pipeline Demo — Automated IaC Security Scanning

A small project demonstrating how security is *automated in a CI/CD pipeline*.
Every push triggers a GitHub Actions workflow that scans the Terraform
infrastructure code for misconfigurations using **Checkov**, before any
infrastructure is deployed ("shift-left" security).

## Pipeline flow
```mermaid
flowchart LR
    A[Push code to GitHub] --> B[GitHub Actions triggers]
    B --> C[Checkov scans Terraform]
    C --> D{Security issues?}
    D -->|Yes| E[Report findings in pipeline]
    D -->|No| F[Pass]
```

## What it does
- Defines an AWS S3 bucket as **Infrastructure as Code** (Terraform)
- On every push, **Checkov** audits the code against AWS security best practices
- Findings appear directly in the CI pipeline for review

## Security hardening (find → fix → document)
I used the scanner to identify misconfigurations, then remediated the core ones:
- Public Access Block enabled
- Versioning enabled (protects against deletion/overwrite)
- KMS encryption at rest, with automatic key rotation
- Lifecycle configuration added

**Result: improved from 5 passed / 7 failed → 16 passed / 5 failed.**
The remaining findings (cross-region replication, access logging, event
notifications) require additional production infrastructure and are documented
as out of scope for this demo — an example of pragmatic risk acceptance.

## Tools used
- Terraform — infrastructure as code
- Checkov — IaC static security scanning
- GitHub Actions — CI/CD automation
