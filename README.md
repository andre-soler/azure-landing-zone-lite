# Azure Landing Zone Lite

A lightweight, reusable Azure landing zone for small and medium businesses, built with Terraform.
One run delivers an organized and secure Azure foundation: resource organization, policy as code,
role-based access, central logging, security posture and budgets.

> **Status:** in progress

## What it delivers

| Area | What is configured |
| --- | --- |
| Organization | Resource groups per zone, naming convention, mandatory tags |
| Governance | Azure Policy initiative (allowed regions, required tags, HTTPS-only storage, no public IPs on VMs) |
| Identity | RBAC assigned to groups, never to individual users; custom developer role |
| Logging | Central Log Analytics workspace, Activity Log diagnostics, critical change alerts |
| Security | Microsoft Defender for Cloud (foundational CSPM), Secure Score tracking |
| Cost | Subscription budget with 50%, 80% and 100% alerts |

## Lab constraints

This project was built on an Azure for Students subscription inside a university tenant.
Before writing any code, the environment was assessed and the design adapted:

| Capability | Lab status | Design decision |
| --- | --- | --- |
| Management groups | Not available | Zones modeled as resource groups; the scope is a module variable ([ADR 001](docs/adr/001-scope-as-variable.md)) |
| Create resources | Owner on subscription | Standard deployment |
| Assign policies | Owner on subscription | Assigned at subscription scope |
| Assign roles (RBAC) | Owner on subscription | Standard role assignments |
| Create Entra ID groups | Blocked by tenant | User-assigned managed identities stand in for groups ([ADR 002](docs/adr/002-identities-instead-of-groups.md)) |

In a real client environment, the same modules target a management group and existing Entra ID groups
by changing variables only.

## Repository structure

~~~
bootstrap/          Remote state storage (run once)
modules/            Reusable building blocks
environments/lab/   Lab environment that composes the modules
docs/adr/           Architecture decision records
.github/workflows/  CI/CD with OIDC
~~~

## Roadmap

- [x] Environment assessment and repository scaffold
- [ ] Remote state backend
- [ ] Resource organization and tags
- [ ] Policy as code
- [ ] Identity and access
- [ ] Central logging and alerts
- [ ] Defender for Cloud and budgets
- [ ] CI/CD with GitHub Actions and OIDC
- [ ] Architecture diagram, evidence and results

## Author

André Soler — Cloud & Application Security
[LinkedIn](https://linkedin.com/in/andresolereng) · [GitHub](https://github.com/andre-soler)
