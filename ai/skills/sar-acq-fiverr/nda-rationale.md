# Fiverr Beta NDA Rationale & Framing Guide
# File: nda-rationale.md
# Author: Felipe Figueiredo
# Created: 2026-12-12
# Last update: 2026-12-12

---

NOTE: this placeholder is made available pre-alpha development to satisfy skill definition including all reference files.
Alpha development of this reference file will be conducted within a real-world client negotiation PM thread.
At the end of this negotiation, client feedback will be inforporated into a Beta development that will be incorporated into the skill git versioning.

## Purpose

Internal reference for `sar-pm` explaining how Fiverr's platform rules interact with client confidentiality requests, why `sar-core` stays channel-agnostic until `sar-acq-direct` legal templates are expanded, and how to frame NDA discussions accurately without over-promising.

## 1. Fiverr TOS Section 8.10 Positioning

- Many academic physicians, graduate researchers, and small biotech startups ask for an NDA out of institutional habit rather than a need for bespoke legal drafting.
- Fiverr's Terms of Service (Section 8.10, Confidentiality) already bind sellers to treat non-public buyer information and deliverables as confidential. Citing this baseline directly reassures most prospects immediately without stalling the sale over external legal paperwork.

## 2. Marketplace Storage & Data Hygiene Framing

- **Marketplace Infrastructure Reality:** Files uploaded to Fiverr chat or order pages transit and reside on Fiverr's marketplace storage infrastructure. Never claim that Fiverr itself is a HIPAA-covered Business Associate or an institutional air-gapped vault.
- **Recommended Buyer Practice:** Advise clinical buyers to upload **de-identified datasets** (free of direct patient identifiers such as names, medical record numbers, exact birthdates, or national IDs) prior to transmission, aligning with standard HIPAA Safe Harbor and LGPD data-minimization principles.
- **Local Workstation Boundary:** Once downloaded for analysis, files are processed exclusively on the consultant's local machine in R and isolated from Git repositories via `.gitignore`.

## 3. Channel Separation Rationale

- `sar-core` remains strictly channel-agnostic so Fiverr TOS citations (`Section 8.10`) do not leak into Direct consulting proposals, and Direct invoicing/jurisdiction clauses do not leak into Fiverr orders.
- Once `sar-acq-direct` is expanded with formal legal/NDA templates, shared platform-agnostic clauses (IP license, `.gitignore` isolation, AI opt-out, and Portfolio `Options A-D`) can be consolidated cleanly into `sar-core`.

## 4. Triage Sequence for `sar-pm`

1. **Routine "Do you keep data confidential?" inquiry:** Send the plain-ASCII confidentiality quick response (`client-chat-templates.md`), citing Fiverr TOS Section 8.10, local R / `.gitignore` isolation, and Portfolio `Options A-D`.
2. **Request for written terms in the order:** Append the applicable clauses from `nda-addon-clauses.md` directly into `Scope Lock Part II` and record `Agreement / NDA: Scope Lock NDA Add-on` in `Part I`.
3. **Client insists on signing their own multi-page institutional NDA:** Pause quoting and consult the Principal Biostatistician before agreeing, as reviewing third-party legal contracts requires custom administrative scope.
