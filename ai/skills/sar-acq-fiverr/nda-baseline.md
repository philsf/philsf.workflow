# Fiverr Beta NDA Baseline
# File: nda-baseline.md
# Author: Felipe Figueiredo
# Created: 2026-12-12
# Last update: 2026-12-12

---

NOTE: this placeholder is made available pre-alpha development to satisfy skill definition including all reference files.
Alpha development of this reference file will be conducted within a real-world client negotiation PM thread.
At the end of this negotiation, client feedback will be inforporated into a Beta development that will be incorporated into the skill git versioning.

## Baseline Confidentiality & Data Protection Terms (Fiverr Orders)

These baseline protections apply automatically to all Fiverr engagements without requiring a separate third-party contract or custom legal review:

1. **Fiverr Terms of Service Confidentiality (Section 8.10):** Under Fiverr's Terms of Service (Confidentiality, Section 8.10), all non-public information, datasets, study protocols, and deliverables shared within a Fiverr order are bound by mutual confidentiality obligations. Neither party may disclose confidential order materials to unauthorized third parties.
2. **Intellectual Property & Deliverable Ownership:** Upon full payment and order completion, the client retains sole ownership of all client-supplied data and receives full rights to use, reproduce, modify, and publish the delivered statistical reports, tables, and figures. The consultant retains ownership of pre-existing code templates, generic R pipeline architecture, and general methodological know-how.
3. **Local R Execution & Version-Control Isolation:** All data cleaning, statistical modeling, and diagnostic checks run locally in R on the consultant's workstation rather than on public cloud analytics portals. Raw client datasets, analytic extracts, and sensitive identifiers are excluded from Git version control via `.gitignore` rules and are never committed to public or private code repositories.
4. **Pre-Order Portfolio Release Default (`Option A`):** By default, completed deliverables are eligible for `Option A: Public Document` in the consultant's academic/professional portfolio (`Scope Lock Part II`), with the client retaining the ongoing right at any time before or after delivery to request a change to `Option B` (delayed release), `Option C` (redacted PDF), or `Option D` (confidential metadata-only entry).
