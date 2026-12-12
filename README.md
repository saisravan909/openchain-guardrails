# OpenChain Guardrails: Docs-as-Code & Policy-as-Code Reference Architecture

[![License: Apache-2.0](https://img.shields.io/badge/License-Apache_2.0-blue.svg)](https://opensource.org/licenses/Apache-2.0)
[![OpenChain ISO/IEC 5230](https://img.shields.io/badge/OpenChain-ISO%2FIEC_5230-0052CC.svg)](https://www.openchainproject.org/)
[![OpenChain Security ISO/IEC 18974](https://img.shields.io/badge/OpenChain_Security-ISO%2FIEC_18974-00875A.svg)](https://www.openchainproject.org/)
[![OpenChain Conformance CI](https://github.com/saisravan909/openchain-guardrails/actions/workflows/openchain-conformance.yml/badge.svg)](https://github.com/saisravan909/openchain-guardrails/actions/workflows/openchain-conformance.yml)
[![Policy Engine: OPA / Rego](https://img.shields.io/badge/Policy_Engine-OPA_Rego-5C4EE5.svg)](https://www.openpolicyagent.org/)
[![Docs-as-Code: Vale & Markdownlint](https://img.shields.io/badge/Docs--as--Code-Vale_%26_Markdownlint-2E7D32.svg)](https://vale.sh/)

> **Companion Reference Repository** for the Linux Foundation Member Summit session: *"Docs-as-Code and Policy-as-Code: Scaling OpenChain Conformance Without Slowing Teams Down."*

---

## Executive Summary

Open source compliance programs rarely fail from a shortage of policy documents. They fail in the gap between static internal wikis, manual review queues, and distributed engineering repositories.

**OpenChain Guardrails** demonstrates a vendor-neutral, self-validating architecture that operationalizes **OpenChain License Compliance (ISO/IEC 5230)** and **OpenChain Security Assurance (ISO/IEC 18974)** directly inside version control:

1. **Docs-as-Code ("Invisible Mentors"):** Living Markdown playbooks and contribution guides are versioned alongside code and automatically linted for clarity, terminology, and broken links on every pull request.
2. **Policy-as-Code ("Self-Service Guardrails"):** Declarative Open Policy Agent (OPA) Rego rules verify repository hygiene, SPDX license metadata, security disclosure policies, and SBOM artifacts before merge.
3. **Continuous Conformance Evidence:** Every CI run produces deterministic, machine-verifiable JSON evaluation artifacts ready for OSPO oversight and external audits.

---

## Architecture: Closing the Wiki-to-Repository Drift Gap

```mermaid
flowchart LR
    subgraph Governance["OSPO & Legal Intent (Version Controlled)"]
        A["docs/openchain-playbook.md<br/>(Human-Readable Guidance)"]
        B["policies/openchain.rego<br/>(Machine-Executable Rules)"]
    end

    subgraph Developer["Developer Workflow"]
        C["Pull Request Opened / Updated"]
    end

    subgraph CI["Automated Conformance Gate (GitHub Actions)"]
        D["Docs-as-Code Linter<br/>(Markdownlint + Vale)"]
        E["Repository & SPDX Inspector<br/>(Metadata + SBOM Baseline)"]
        F["OPA Policy Evaluator<br/>(ISO/IEC 5230 & 18974 Checks)"]
    end

    subgraph Outcomes["Audit & Developer Outcomes"]
        G["Inline PR Remediation Feedback"]
        H["Signed Conformance Evidence Artifact"]
    end

    A --> D
    B --> F
    C --> D
    C --> E
    E --> F
    D --> G
    F --> G
    F --> H

    style Governance fill:#f4f7fb,stroke:#2b579a,stroke-width:1.5px
    style CI fill:#f3faf6,stroke:#1e7e34,stroke-width:1.5px
    style Outcomes fill:#fdf8f2,stroke:#b45309,stroke-width:1.5px
```

---

## Pull Request Self-Service Feedback Loop

Instead of waiting days for an OSPO manual review ticket, developers receive immediate, actionable verification in seconds:

```mermaid
sequenceDiagram
    autonumber
    actor Dev as Developer
    participant PR as Pull Request
    participant CI as OpenChain CI Gate
    participant OPA as OPA Policy Engine
    participant Audit as Evidence Store

    Dev->>PR: Push commit & open PR
    PR->>CI: Trigger conformance workflow
    par Parallel Verification
        CI->>CI: Lint playbooks & PR templates (Markdownlint/Vale)
        CI->>CI: Generate repository posture & SPDX/SBOM snapshot
    end
    CI->>OPA: Evaluate snapshot against policies/openchain.rego
    alt Non-Compliant Posture Detected
        OPA-->>CI: Return specific rule violation & remediation hint
        CI-->>PR: Block merge & post actionable fix instructions
        Dev->>PR: Apply fix & push update
    else Conformance Verified
        OPA-->>CI: Pass (ISO/IEC 5230 & 18974 checks satisfied)
        CI->>Audit: Export conformance-report.json artifact
        CI-->>PR: Approve check & unblock merge
    end
```

---

## OpenChain Control Mapping Matrix

This repository enforces concrete technical controls mapped directly to OpenChain international standards:

| OpenChain Requirement | Standard Reference | Docs-as-Code Control | Policy-as-Code Control (`policies/openchain.rego`) |
| :--- | :--- | :--- | :--- |
| **Program Foundation & Awareness** | ISO/IEC 5230 §3.1 | `docs/openchain-playbook.md` linted on every PR | Verifies playbook and `CONTRIBUTING.md` exist and are non-empty |
| **Defined Roles & Escalation** | ISO/IEC 5230 §3.2 | Clear OSPO escalation paths in playbook | Enforces presence of `CODEOWNERS` for governance files |
| **License & Artifact Compliance** | ISO/IEC 5230 §3.3 / §3.4 | Standardized PR checklist in `PULL_REQUEST_TEMPLATE.md` | Verifies OSI-approved `LICENSE` and SPDX identifier hygiene |
| **Vulnerability Disclosure & Security** | ISO/IEC 18974 §3.1 / §3.2 | Security reporting instructions in `SECURITY.md` | Enforces `SECURITY.md` presence and SBOM generation gate |

---

## Phased Enterprise Rollout Model (Crawl, Walk, Run)

Organizations can adopt this blueprint incrementally without disrupting active delivery teams:

* **Phase 1 — Crawl (Visibility & Living Docs):** Deploy `docs/openchain-playbook.md` and run CI checks in non-blocking advisory mode to establish baseline telemetry across repositories.
* **Phase 2 — Walk (Scoped Enforcement):** Enforce blocking PR gates on new repositories, external-facing open-source releases, and regulated product lines.
* **Phase 3 — Run (Continuous Assurance):** Aggregate `conformance-report.json` outputs across all repositories into an OSPO dashboard to automate OpenChain self-certification and customer assurance packages.

---

## Try It Yourself: 60-Second Conference Hands-On Guide

Evaluators and attendees can test these guardrails directly in GitHub with zero local installation:

1. **Fork & Generate Live Evidence:** Click **Fork** at the top right, open the **Actions** tab on your fork, and run **OpenChain Conformance CI**. Download the `openchain-conformance-evidence` artifact at the bottom of the run to inspect `conformance-report.json`, `repo-posture.json`, and `sbom.spdx.json`.
2. **Simulate Compliance Drift:** In your fork, create a new branch and delete `SECURITY.md` (or remove an `SPDX-License-Identifier` header). Open a Pull Request and watch the OPA Policy Gate block the merge with exact OpenChain ISO/IEC 5230 and 18974 remediation guidance.
3. **Inspect Negative Policy Tests:** Review `sandbox/non-compliant-example.json`, which CI automatically evaluates on every push to verify that missing governance controls trigger deterministic policy denials.
4. **Bootstrap Your Own Repo:** Enable or use this repository as a GitHub template to apply OpenChain Docs-as-Code and Policy-as-Code guardrails to an existing project.

---
## Repository Layout

* `docs/openchain-playbook.md` — Living contributor and maintainer guide explaining OpenChain obligations in plain engineering terms.
* `policies/openchain.rego` — Declarative Open Policy Agent (OPA) policy verifying repository compliance posture.
* `.github/workflows/openchain-conformance.yml` — Self-contained CI pipeline executing Docs-as-Code linting, OPA evaluation, and evidence artifact generation.
* `.github/PULL_REQUEST_TEMPLATE.md` — Developer self-attestation checklist embedded directly into the pull request workflow.
* `CONTRIBUTING.md`, `SECURITY.md`, `CODEOWNERS` — Baseline governance artifacts validated automatically by the pipeline.

---

## License

Released under the [Apache License 2.0](LICENSE).
