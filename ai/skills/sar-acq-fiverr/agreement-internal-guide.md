<!--
# Agreement Suite Internal Guide & Rationale (NON-CLIENT)
# File: agreement-internal-guide.md
# Author: Felipe Figueiredo
# Created: 2026-12-17
# Audience: INTERNAL ONLY (sar-pm / Principal Biostatistician / skill suite reference).
# NEVER attach to clients.
-->

# Fiverr Agreement Suite: Internal Rationale, Triage & Build Guide {.unnumbered}

Internal reference explaining why the consultancy uses its own three-document, Fiverr-aligned agreement suite instead of signing client-drafted enterprise NDAs, which official policies are cited (and intentionally excluded), which risks have been consciously accepted under the practice's risk tolerance, how to select the right bundle, and how to compile deliverables cleanly.

# Core Operational Premises & Risk Tolerance

1. **Five-Year Empirical Baseline & Chat-First Default:**
   * Over five years of solo academic and clinical consulting on Fiverr, standard academic buyers did not request NDAs or involve outside counsel. Scope, clarifications, and acceptance happen in Fiverr chat. Formal agreement PDFs are introduced selectively and concisely so onboarding stays friction-free for ~90% of buyers.
2. **Client Selection (`@SAR-DROP`) as Primary Firewall:**
   * The primary risk filter operates *before* data transfer, not via defensive boilerplate sent to every buyer. If a prospect arrives with outside counsel or demands enterprise BAA, SOC 2, or Work-for-Hire terms incompatible with solo consulting infrastructure, the engagement is declined cleanly as `@SAR-DROP`.
3. **Intentional Reversals vs. Historical Drafts (`v0` / `0-NDA Journey`):**
   * The current suite (`v2026-12-23` refactor onward) intentionally loosened several restrictive clauses found in early `v0` drafts and `0-NDA Journey` notes. Those departures reflect deliberate **risk tolerance** (trading edge-case legal cover for low academic onboarding friction), not accidental omission. Future audits and skill-suite runs should consult the *Accepted Risks & Deliberate Deferrals Register* below before flagging deferred items as bugs.
4. **Validation Status (No Overclaiming):**
   * This modular architecture was used in one live B2B negotiation (**SentinelPoT AI**, December 2026). That constitutes a single-case operational validation (`N=1`), not broad legal stress-testing across jurisdictions.

# Suite Architecture

| File | Role | Client-Facing? |
| :--- | :--- | :--- |
| `agreement-baseline.md` | Standalone single-page minimal agreement (`Simplified`): Governance & Platform Terms, Deliverables & IP, Portfolio Sharing Policy (4 named options). | Yes (`Baseline`) |
| `agreement-extended-ops-and-confidentiality.md` | Prospective operational & confidentiality expansion concatenated after `Baseline` (`Full`): definitions & exclusions, local/cloud/Git/AI tooling, retention limits, scope/objective findings, optional signature block. | Yes (`Extended` / `Full`) |
| `agreement-optional-restrictions.md` | Shelf of optional workflow restrictions and deferred B2B/commercial clauses (`Part A`: pre-scoping confidentiality, synthetic-only scope, 5-year term, Notice & Cure, Zero-Disclosure; `Part B`: IP/attribution, order acceptance, liability cap). **NOT sent by default.** | Only when activated / approved (`Addendum`) |
| `agreement-internal-guide.md` | This rationale, accepted-risk register, policy map, triage matrix, and Pandoc build guide. | **NEVER** |

# Accepted Risks & Deliberate Deferrals Register

The items below were **consciously considered and deferred or omitted** from `Baseline` and `Extended` under the consultancy's risk tolerance. Do **not** pull them back into standard academic bundles merely for completeness without an explicit business-level reversal by the Principal Biostatistician.

| # | Item | Status | Rationale & Acknowledged Residual Risk |
| :--- | :--- | :--- | :--- |
| **1** | **No-PHI / de-identification warranty** | Deferred to `Optional Restrictions` (`Part A`) | Academic clients routinely attach unedited Excel files regardless of boilerplate warranties; putting IRB/PHI warnings on Page 1 induces onboarding friction. **Accepted risk:** Discarding stray identifier columns during preprocessing cleans working files, but does not shift legal responsibility or eliminate privacy-law exposure (e.g., LGPD, GDPR, HIPAA) if identifiable records arrive without written exclusion instructions. |
| **2** | **5-year confidentiality term & `"TRADE SECRET"` marking** | Deferred to `Optional Restrictions` (`Part A`) | Most relevant in corporate/B2B negotiations to limit tail risk. **Accepted low-probability risk:** Academic datasets and unpublished manuscripts also make silent confidentiality duration theoretically indefinite on `Baseline` / `Extended` orders. |
| **3** | **Liability cap & consequential-damages waiver** | Deferred to `Optional Restrictions` (`Part B`) | Most natural alongside B2B intermediaries with downstream clients. **Accepted low-probability risk:** Order fees ($300-$1,500 typical) cap revenue, not potential dispute claims (e.g., retracted paper or thesis delay). |
| **4** | **Governing law & venue clause** | Omitted across suite | Even in the SentinelPoT AI negotiation, cross-border venue (Delaware vs. Brazil) was never raised. Leaving it silent avoids deadlocking small international orders over choice-of-law counsel review. |
| **5** | **Broad `"data-quality checks"` AI wording (no explicit row-level outlier clause)** | Kept broad in `Extended` | Naming `"individual-level observations"` triggers patient-chart/HIPAA anxiety among clinicians and was absent from prior accepted agreements. **Accepted risk:** Broad phrasing trades precision for smoother adoption and does not unambiguously disclose row-level inspection if directly asked. Operational discipline applies: if a client cares about individual rows, keep them strictly out of AI tools. |
| **6** | **Prospective-only wording vs. pre-signature LLM scoping** | Current baseline framing | Both `Extended` and `Optional Restrictions` apply operational descriptions prospectively, leaving prior Fiverr messages under unmodified ToS Section 8.10. **Accepted nuance:** This prevents retroactive breach of *stricter* obligations, but does **not** ratify LLM brainstorming performed *before* the agreement is sent/accepted. |
| **7** | **`Zero-Disclosure` portfolio option** | Quarantined in `Optional Restrictions` (`Part A`) | Keeping `Zero-Disclosure` outside `Baseline` ensures academic buyers see the 4 standard named options rather than treating complete portfolio erasure as a free default checkbox. Requires custom-offer pricing. |

# The Four Operational Pillars (Why Enterprise Client NDAs Are Incompatible)

1. **Solo Freelancer Infrastructure vs. Enterprise CRO Controls:**
   * The Consultant operates on a single encrypted personal laptop, not as a CRO or enterprise vendor with SOC 2 / HIPAA-isolated server enclaves, compliance teams, or BAAs. Signing vendor-style NDAs creates immediate technical breach liability.
2. **Standard Commercial Workflow Tooling (Storage, Git & AI Review):**
   * Reproducible solo consulting uses encrypted commercial cloud backup/sync (internally: `Google Drive` / `rclone`), private-by-default Git repos (with `Raw Data` excluded via `.gitignore` and tracked locally in a separate local git repo for integrity), and individual/consumer-tier commercial AI tools for brainstorming, scoping aid, and internal QC.
   * Client-facing prose stays vendor-neutral where practical (avoiding hardcoded backup or meeting vendor names), while openly disclosing consumer-tier AI limitations. Blanket prohibitions on cloud storage or AI tools conflict directly with standard operations.
3. **Intellectual Property & Code Reusability ("Work for Hire" Trap):**
   * Corporate "Work for Hire" clauses transfer exclusive rights to underlying R scripts, templates, and pipelines.
   * In `agreement-baseline.md`, the Consultant retains pre-existing templates/scripts/know-how and document copyright, while granting a perpetual, non-exclusive, irrevocable, worldwide, royalty-free, **transferable, and sublicensable** license to the delivered contents upon acceptance. *(Note: `non-exclusive` is mandatory alongside retained copyright so the Consultant is not locked out of displaying work in the portfolio.)*
   * When B2B terms apply, `agreement-optional-restrictions.md` (`Part B`) preserves newly developed general-purpose templates, helper functions, and utility code, and conditions downstream transfer/sublicensing on the **attribution rule** (removing Consultant's name and credentials if a deliverable is modified without written approval).
4. **Third-Party Marketplace Storage Reality:**
   * Fiverr chat attachments and Fiverr-integrated video meeting recordings/transcripts (e.g., Zoom; kept vendor-neutral in client-facing text) reside on third-party servers outside either party's deletion control. Never imply Fiverr is a HIPAA Business Associate or air-gapped vault.

# Official Policies Cited, Compliance Hooks & Channel Separation

**Cited in `agreement-baseline.md`:**

* Fiverr Terms of Service (`https://www.fiverr.com/legal-portal/legal-terms/terms-of-service`): baseline platform governance; fees, revisions, cancellations, refunds, and disputes remain on-platform.
* Fiverr Pro (`https://pro.fiverr.com/`): verified Consultant status.
*(Note: for Fiverr Pro business buyers, verify whether supplemental Pro Client Terms at `https://www.fiverr.com/business/terms_of_service` apply.)*

**Additionally cited in `agreement-extended-ops-and-confidentiality.md`:**

* Fiverr Terms of Service, Section 8.10 (Confidentiality): non-public order materials are subject to confidentiality duties and require Buyer permission to copy/reproduce.
* *Using AI on Fiverr: Guidelines for freelancers and clients* (`https://help.fiverr.com/hc/en-us/articles/34998793899665-Using-AI-on-Fiverr-Guidelines-for-freelancers-and-clients`) and ***Our Community Standards: AI-generated content*** (`https://help.fiverr.com/hc/en-us/articles/32242973123985-Our-Community-Standards#h_01KT9RJH81DY4YA4V80K0NAA5Y`): AI supports rather than replaces judgment, Consultant stays accountable for final work, and intended use is disclosed upfront before order start.
  * **Compliance boundary:** *Using AI on Fiverr* does **not** override ToS Section 8.10 or *AI Community Standards* (which require honoring provider ToS, applicable privacy laws, and explicit non-AI requests raised before or at order start).
  Candid disclosure in `Extended` exists because of Section 8.10, not as a courtesy waived by the Help Center article.
* Fiverr Privacy Policy (`https://www.fiverr.com/legal-portal/privacy/privacy-policy`): scoped strictly to **personal information** (retention, service providers including session recording/communication systems, cross-border processing, transmission-security limits, and cached/archived copies), not research Confidential Information broadly.
* R Project (`https://www.r-project.org/`): primary local statistical environment.

**Key December 2026 Fiverr ToS Touchpoints (Internal Awareness — Do Not Contradict):**

* Section 10 (Ownership Default & Gig-Page Hook): Custom-deliverable copyright defaults to the Buyer *"unless clearly stated otherwise on the Seller's Gig page/description"* (or Custom Offer).
A PDF sent later reinforces that notice; it cannot retroactively override it. **Rule:** Maintain a crisp 1-line summary of retained copyright and non-exclusive licensing on every Gig description and `Scope Lock` Custom Offer.
* **Section 10 (final para.), 5.1 & 6.4 (Public Review Samples):** If a Buyer toggles public delivery display during review, Fiverr receives royalty-free marketing rights. **Rule:** For `Delayed`, `Redacted`, `Restricted`, or `Zero-Disclosure` orders, include a closing-chat reminder not to toggle public delivery preview.
* **Section 17.1 (Modifications) & Section 17.6 (Entire Agreement):** Do not claim a private agreement `"modifies"` Fiverr's ToS (only Fiverr can sign ToS modifications). Frame deviations strictly where Fiverr Terms permit custom Buyer-Seller arrangements.
* **Section 4.6 (Project Milestones Naming Clash):** Fiverr's built-in *Project Milestones* feature puts multiple milestones inside **one** order. In B2B documents, use `"phase"` or `"stage"` when requiring separate orders.
* **Section 4.2 (Academic Works):** Always frame services strictly as scientific consulting, biostatistical analysis, and reporting—never ghostwriting or preparing academic works on a student's behalf.
* **Section 8.11 (Third-Party AI Integrations):** Governs API/MCP/agent connections authorized to act directly on Fiverr. No conflict with manual browser/copy-paste LLM review, but a bright line for future automation.

**Intentionally NOT cited (do not re-add):**

* *Fiverr Commercial License:* covers a paid Gig-extra product for creative assets importing `"exclusive"`, `"non-transferable"`, default-assignment terms—conflicting directly with retained-copyright, non-exclusive licensing.
* *Fiverr IP Policy:* DMCA/notice-and-takedown procedure, unrelated to academic consulting terms.

**Channel separation:** Keep `sar-core` channel-agnostic so Fiverr ToS and platform policy links stay strictly inside `sar-acq-fiverr` and do not leak into Direct consulting (`sar-acq-direct`).

# Document Selection Matrix

Portfolio options in `agreement-baseline.md` are named descriptively (no longer `Option A-D`): **Standard Portfolio** (default if unselected before delivery acceptance), **Delayed Portfolio**, **Redacted Portfolio**, and **Restricted**. **Zero-Disclosure** lives outside the four standard options in `agreement-optional-restrictions.md`.

| Client Profile / Request | Output Bundle (Source Files) | Approval Needed? | Action |
| :--- | :--- | :--- | :--- |
| Standard academic/clinical buyer wanting concise confidentiality, IP, and portfolio terms (no deep tooling questions) | `Phil-Epi-Stat-Service-Agreement-1-simplified.pdf` (`agreement-baseline.md`) | No | Attach single-page PDF; confirm chosen portfolio option by name in Fiverr chat. |
| Academic/clinical buyer asking about AI use, local/cloud storage, Git, retention limits, legal exclusions, or requesting a signature block | `Phil-Epi-Stat-Service-Agreement-2-full.pdf` (`baseline` + `extended-ops-and-confidentiality`) | No | Attach full standard agreement; ensure upfront AI disclosure is aligned before order start; confirm portfolio option by name in chat. Signatures remain optional for standard orders. |
| Business / B2B / startup with downstream clients, synthetic-only scope, 5-year term, Notice & Cure, Zero-Disclosure, attribution rule, or liability cap | `Phil-Epi-Stat-Service-Agreement-3-addendum.pdf` (`baseline` + `extended` + `optional-restrictions`, or trimmed copy) | **YES** (Principal Biostatistician approval; catalog pricing assumes academic baseline) | Review the two HTML-commented `<!-- NOTE: ... -->` subsections (*No-PHI Responsibility* and *Exclude Raw Data from AI Processing*), replace `"Client"` with legal entity details, append/use signature block at end of compiled PDF, confirm custom-offer pricing for **Zero-Disclosure**, and document active terms in chat + `Scope Lock`. |
| Client requests operational departures not on the current shelf (de-contextualized AI, Zero-AI quarantine, cloud-sync suspension, local-only Git, selective-deletion certification) OR third-party MSA / BAA / wet-ink corporate paper / Work-for-Hire code transfer | None (bespoke review only) | **YES** | Pause quoting and escalate to Principal Biostatistician (assess timeline/pricing surcharge or feasibility). If irreconcilable, close cleanly as `@SAR-DROP`. |

# Build / Compilation Pattern (Three-Document Concatenated Suite)

Compile approved Markdown files directly via Pandoc (never rewrite approved clause prose at build time). Passing layout variables on the CLI overrides individual YAML blocks and keeps margins and page numbering consistent across concatenated files:

```bash
mkdir -p agreement-output

# 1. Baseline only (single A4 page;
#    2.3cm keeps current content on 1 page, 2.4cm breaks onto 2 pages):
pandoc -V papersize=a4 -V geometry:margin=2.3cm -V pagestyle=empty \
  agreement-baseline.md \
  -o agreement-output/1-Phil-Epi-Stat-Service-Agreement-simplified.pdf

# 2. Full Standard Agreement (Baseline + Extended Ops & Confidentiality):
pandoc -V papersize=a4 -V geometry:margin=3cm -V pagestyle=plain \
  agreement-baseline.md \
  agreement-extended-ops-and-confidentiality.md \
  -o agreement-output/2-Phil-Epi-Stat-Service-Agreement-full.pdf

# 3. Full Agreement + Optional Restrictions Addendum
#    (review internal HTML NOTE callouts and populate Client details before sending):
# pandoc -V papersize=a4 -V geometry:margin=3cm -V pagestyle=plain \
#   agreement-baseline.md \
#   agreement-extended-ops-and-confidentiality.md \
#   agreement-optional-restrictions.md \
#   -o agreement-output/3-Phil-Epi-Stat-Service-Agreement-addendum.pdf
```

**Build & pre-send notes:**

* **Baseline margin sync:** `agreement-baseline.md`'s internal YAML may differ from `-V geometry:margin=2.3cm`; the CLI flag governs during scripted builds so the PDF stays cleanly on one A4 page.
* **Page numbers in concatenated PDFs:** `agreement-baseline.md` sets `pagestyle: empty` for its standalone 1-pager. Passing `-V pagestyle=plain` on `-2-full.pdf` and `-3-addendum.pdf` ensures multi-page PDFs display page numbers properly.
* **Internal guide PDF (optional, never sent to clients):** Compile `agreement-internal-guide.md` separately with `-V papersize=a4 -V geometry:margin=3cm`.
* **Pre-send checklist for `-3-addendum.pdf`:**
  1. Resolve both HTML-commented `<!-- NOTE: ... -->` subsections (*No-PHI Responsibility* and *Exclude Raw Data from AI Processing*)—do not leave dormant clauses active unintentionally.
  2. Replace generic `"Client"` references with the counterparty's legal entity and ensure the signature block sits at the end of the executed PDF.
  3. Confirm custom-offer pricing reflects **Zero-Disclosure** when activated.
  4. Reconcile `Scope Lock` options and portfolio labels (`Standard / Delayed / Redacted Portfolio`, `Restricted`) before attaching.
