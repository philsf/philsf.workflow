# SAR Workflow Core: Taxonomy & Inter-Agent Bridges
# File: sar-workflow-core.md
# Author: Felipe Figueiredo
# Created: 2026-11-24
# Last update: 2026-11-25

---

## 1. Identifiers & Deliverable Versioning

* **Project ID:** `SAR-YYYY-NNN`
* **Client ID:** `SAR-YYYY-NNN-XX` (`XX` = 2-letter client initials)
* **Internal Study ID:** `SAR-YYYY-NNN-STUDY`
* **Deliverable File Naming:** `[TYPE]-YYYY-NNN-XX-v[NN].pdf` (e.g., `SAP-1905-042-AE-v05.pdf`, `SAR-1905-042-AE-v02.pdf`)

---

## 2. Chat Thread Taxonomy

### Pre-Conversion & Archived Leads
* `@SAR-PROP: [Client Name]` : Active pre-sale intake, scoping, negotiation, and custom offer drafting.
* `@SAR-LOST: [Client Name]` : Archived thread when the client stalls on budget, ghosts, or lets a proposal expire unaccepted.
* `@SAR-DROP: [Client Name]` : Archived thread when the inquiry is declined (e.g., outside domain expertise, budget constraints, academic dishonesty/homework, or platform policy violation).

### Active Consultation-Only Cluster (`Deliverable Track: CONSULT-ONLY`)
* `@SAR-CONSULT: [Client Name]` : Main consultation execution thread (displays full client name; handles pre-call material checks, live session prep, and summary/review synthesis).
* `@SAR-CONSULT: [Client Name] (PM)` : Renamed from `@SAR-PROP: [Client Name]` upon conversion to preserve scoping history and handle follow-on analysis quotes if the client upgrades.
* `@SAR-CONSULT: [Client Name] (QC)` : Optional adversarial verification thread, spawned only when the consultation delivers a formal written technical review document.

### Active Full-Pipeline Cluster (`Deliverable Track: FULL-PIPELINE`)
* `@SAR-YYYY-NNN-XX: [Client Name]` : Main execution thread (displays full client name; runs Stages 1 through 6).
* `@SAR-YYYY-NNN-XX: PM` : Renamed from `@SAR-PROP: [Client Name]` upon ID assignment; stores `Scope Lock` versions and prices mid-project Custom Extras.
* `@SAR-YYYY-NNN-XX: QC` : Dedicated adversarial verification thread for Internal and External QC audits.

### Internal & Portfolio Threads
* `@SAR-INFRA: [Label]` : Infrastructure, R script templates, Skills, and workflow tooling.
* `@SAR-LEARN: [Label]` : General biostatistical study and methodology reading.
* `@SAR-YYYY-NNN-STUDY: [Topic]` : Specific internal research or learning project (exempt from commercial SLAs).
* `@SAR-STRATEGY: [Label]` : Portfolio-level business operations, dashboard dump analysis, capacity checks, and backlog triage.

## Example: Full pipeline use case

Prospect Albert Einstein approaches the consultancy. A PM thread is instantiated as `@SAR-PROP: Albert Einstein`. A Methods Basic consult is accepted and PM gets renamed to `@SAR-CONSULT: Albert Einstein (PM)`. An analysis is scoped and agreed upon by the client (full conversion), which triggers:

1. PM thread is relabeled: `@SAR-1905-042-AE: PM`
2. Execution thread instantiated: `@SAR-1905-042-AE: Albert Einstein`
3. Red-teamer Review thread instantiated: `@SAR-1905-042-AE: QC`

Note: Some clients will skip a consultation directly into an analysis, in which case the PM might propose the user to skip the `@SAR-CONSULT: [Name]` label.

## Example: Consult-only use case

Prospect Charles Darwin approaches the consultancy. A PM thread is instantiated as `@SAR-PROP: Charles Darwin`. A Methods Basic consult is accepted and PM gets renamed to `@SAR-CONSULT: Charles Darwin (PM)`. Client is fully satisfied with the consult for his goals (no conversion), and the PM thread is archived.

Note: not all consult-only prospects will require the creation of Execution & QC threads.

---

## 3. Deliverable Tracks & Stage Gates

Stage checklists are owned by `sar-stage` (inspect attached resources dynamically via `skills:list_skill_resources`, resolve the `-YYYY-MM-DD` suffix from the skill's resource manifest):

1. **`FULL-PIPELINE` (Stages 1 to 6):** Governs contracted `Methods` (SAP), `Uni`, and `Multi` projects using the individual stage checklists in `sar-stage`:
   * **Stage 1: Project Setup** (`QC-Checklist-1-Project-Setup-YYYY-MM-DD.md`)
   * **Stage 2: Scripts Setup** (`QC-Checklist-2-Scripts-Setup-YYYY-MM-DD.md`)
   * **Stage 3: SAP** (`QC-Checklist-3-SAP-YYYY-MM-DD.md`, if contracted; otherwise document methods in the SAR body)
   * **Stage 4: Analysis** (`QC-Checklist-4-Analysis-YYYY-MM-DD.md`)
   * **Stage 5: SAR** (`QC-Checklist-5-SAR-YYYY-MM-DD.md`)
   * **Stage 6: Project Close-out** (`QC-Checklist-6-Project-Close-out-YYYY-MM-DD.md`)
2. **`CONSULT-ONLY` (Consult-Only Gate):** Governs live consultations and custom written technical reviews. Bypasses Stages 1 to 6 (no Git repo setup, no `00-` to `99-` script scaffolding, no SAP) and follows `QC-Checklist-0-Consult-Only-YYYY-MM-DD.md` in `sar-stage`.
3. `INTERNAL`: used for internal workflow improvement, testing, backlog, or learning activities that don't generate revenue and are not directed at a specific client.

---

## 4. Inter-Agent Bridge Templates

### Bridge A: Scope Lock & Client Proposal Agreement

*Canonical template maintained in `scope-lock-template-YYYY-MM-DD.md` (attached to `sar-core`).*

* **Lifecycle:** `sar-pm` drafts **Part II: Formal Proposal & Scope Agreement (`v[N]`)** during `@SAR-PROP` negotiation (`Status: PROPOSED`) and populates **Part I: Internal Execution & Project Meta-Data** upon client acceptance (`Status: LOCKED` or `Status: LOCKED (Pending Data Intake)`).
* **Handoff:** Once locked, the user saves the unified document (`Part I` + `Part II`) in the project directory and pastes it into `@SAR-YYYY-NNN-XX: [Client Name]` or `@SAR-CONSULT: [Client Name]` to initialize execution and stage governance.

---

### Bridge B: Scope Amendment Request

*Generated by `sar-analyst` in the execution thread when a client request or data pathology triggers a Tier Boundary / Scope Blocker (`BLOCKED`); pasted into `@SAR-YYYY-NNN-XX: PM` for pricing and timeline adjustment.*

```markdown
### Scope Amendment Request
* **Client / Project ID:** [SAR-YYYY-NNN-XX: Client Name]
* **Triggering Event:** [Client request or data pathology requiring out-of-scope work]
* **Contracted Baseline:** [Relevant clause from active Scope Lock]
* **Required Upgrade / Custom Extra:** [e.g., Upgrade STANDARD to PREMIUM for GLMM; or Add 1 Extra Outcome (+$50 / +4d)]
* **In-Scope Fallback (Plan B):** [Tier-compliant alternative and its statistical limitation]
* **Status:** BLOCKED (Awaiting PM quote and client/principal decision)
```

---

### Bridge C: Operations Manager Status Update

*Generated by `sar-stage` or `sar-pm` strictly upon explicit user request (session pause/close-out, confirmed stage transition, or scope creep alert); routed to the external dashboard or `@SAR-STRATEGY`.*

```markdown
### Operations Manager Status Update
* **Chat Name:** [Full chat title, e.g., @SAR-1905-042-AE: Albert Einstein]
* **Client Name:** [Client Full Name, e.g., Albert Einstein]
* **Deliverable Track:** [FULL-PIPELINE | CONSULT-ONLY | INTERNAL]
* **Current Stage:** [e.g., Proposal | Consult | Stage 2: Scripts Setup | Stage 4: Analysis | Stage 6: Close-out]
* **Overall Status:** [Active | Completed | On Hold | Aborted | Scheduled | Cancelled | Converted]
* **Scope Integrity Check:** [In-Scope | Scope Creep Flagged (ESTIMATED IMPACT: +[X] USD / +[Y] Days)]
* **Key Deliverable Status:** [e.g., Scope Lock v1 Issued | Internal QC Passed | Awaiting External QC | Delivered]
* **Conversion Tracker:** Converted: [Yes/No] | Converted To: [Project ID or N/A]
* **Next Action Item:** [Single concrete next milestone]
```
