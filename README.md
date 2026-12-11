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

Open source compliance programs rarely fail from a shortage of policy documents. They fail in the drift between static internal wikis, manual review queues, and distributed engineering repositories.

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
