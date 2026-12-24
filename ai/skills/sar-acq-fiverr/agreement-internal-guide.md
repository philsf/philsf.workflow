# Fiverr NDA Rationale & Framing Guide
# File: nda-rationale.md
# Author: Felipe Figueiredo
# Created: 2026-12-12
# Last update: 2026-12-12

---

NOTE: this placeholder is an alpha release, to be stress-tested.
Alpha development of this reference file was be conducted within a real-world client negotiation PM thread.
If the prospect client reviews and reacts to it, client's feedback will be inforporated into a Beta release that will be incorporated into the skill git versioning.
In the scenario that the prospect client ghosts, stress-testing from alpha to beta will be conducted in a debate with a Panel of LLMs.

# Fiverr NDA Rationale & Framing Guide

## Purpose

Internal reference for `sar-pm` explaining why the consultancy uses its own workflow-aligned Scientific Services Agreement (`nda-baseline.md` + `nda-addon-clauses.md`) instead of signing client-drafted corporate NDAs, how Fiverr's platform rules govern confidentiality, and how to price operational concessions ("corporate tax") rather than rejecting workable leads.

---

## 1. Core Commercial Posture (Scientist-to-Scientist Anchor)

1. **The Consultancy's Workflow Is the Fixed Baseline:**
   * This practice is operated by an independent scientist serving other scientists, not an enterprise vendor catering to corporate procurement checklists.
   * Our standard scientific workflow (local statistical execution primarily in R or similar, encrypted primary laptop storage, encrypted removable/cloud backups, private Git repositories with `.gitignore` data exclusions plus a separate local Git repository for raw data integrity, commercial LLM review, and retention of Background IP and document copyright) is the default baseline.
   * Prospective clients adapt to our operational framework; we do not rewrite our agreement around a client's corporate NDA template.

2. **Asymmetric Negotiation & "Corporate Tax" Pricing Rule:**
   * Never start drafting from a prospect's institutional or startup NDA checklist.
   * Present `nda-baseline.md` first without pre-emptive operational restrictions. Keep maximum legitimate latitude in the baseline (avoiding unnecessary constraints) so we do not impose unpaid restrictions on ourselves when a client does not require them.
   * When a client requests restrictions beyond the baseline (cloud-sync exclusion, raw-data AI exclusion, scheduled local working-directory purge, or full stealth portfolio omission), deploy the matching module from `nda-addon-clauses.md`, record it in the Scope Lock, and apply an implicit fee surcharge ("corporate tax") proportional to the operational friction or lost portfolio value.

3. **True Walk-Away Boundaries (`@SAR-DROP` vs. Priceable Friction):**
   * **Priceable Friction:** Behavioral and workflow concessions that can be genuinely executed on a personal workstation (including stealth engagements with zero public portfolio listing) are negotiable when the price justifies the overhead.
   * **Non-Negotiable Walk-Away (`@SAR-DROP`):** Reserve `@SAR-DROP` preferentially for: (a) **out-of-scope technical demands** outside what can be adapted from biostatistics/epidemiology techniques; (b) **academic fraud or scientific misconduct** (doing homework or tests for students, fabricated results); and (c) **incompatible infrastructure warranties** (signing claims that a solo laptop workstation is a SOC 2 or HIPAA-audited server enclave, or accepting Work-for-Hire surrender of reusable R templates).

4. **Signature Block Convention (`Section 5`):**
   * Keep `Section 5. Signatures` available in `nda-baseline.md` for clients who request a signed PDF; omit it only when both parties rely solely on Fiverr chat confirmation under Section 1.

---

## 2. The Four Operational Pillars (Why Enterprise Client NDAs Are Incompatible)

1. **Solo Practitioner Infrastructure vs. Enterprise CRO Controls:**
   * The Consultant works on a personal laptop, in a home network environment.
   * Corporate NDAs routinely include clauses that would require enterprise IT infrastructure, physical security audits, or regulatory certifications that a solo practitioner cannot provide.

2. **Standard Commercial Workflow Tooling (Cloud Backup & AI Review):**
   * Reproducible statistical consulting relies on encrypted commercial cloud backup/sync for continuity and commercial AI/LLM tools for analytic brainstorming and technical review (QC of deliverables).
   * Blanket prohibitions on cloud storage and AI tools directly conflict with standard solo consulting operations and are narrowed only via explicit `nda-addon-clauses.md` modules (Clauses 1 and 2) with appropriate pricing.

3. **Intellectual Property & Code Reusability ("Work for Hire" Trap):**
   * Corporate NDAs often enforce "Work for Hire" clauses transferring exclusive ownership of R scripts, templates, and pipelines to the client while prohibiting reuse across projects.
   * Because every analysis builds on pre-existing R templates and reusable statistical pipelines, the Consultant retains ownership of underlying scripts, workflows, and document copyright while granting the Client a perpetual, irrevocable license to use and publish the delivered report or SAP.

4. **Third-Party Marketplace Storage & Data Hygiene Reality:**
   * Section 1 of `nda-baseline.md` explicitly states that files transmitted through Fiverr messaging or order pages, as well as recordings from Fiverr-integrated Zoom meetings, are subject to third-party platform storage beyond either party's deletion control.
   * Demanding local deletion on the Consultant's laptop while uploading raw files into Fiverr chat is operationally inconsistent; clinical buyers should supply **de-identified or synthetic datasets** (free of direct patient identifiers or Protected Health Information) prior to transmission, aligning with HIPAA Safe Harbor and LGPD data-minimization principles.

---

## 3. Fiverr TOS Section 8.10 & Channel Separation

* **Fiverr TOS Section 8.10:** All non-public information, datasets, study protocols, and deliverables shared within a Fiverr order are already bound by mutual confidentiality obligations under Fiverr's Terms of Service (Section 8.10), and written confirmation in Fiverr chat constitutes a binding order record.
* **Channel Separation:** `sar-core` remains channel-agnostic so Fiverr TOS citations (`Section 8.10`) and Fiverr/Zoom platform storage terms do not leak into Direct consulting proposals (`sar-acq-direct`), and Direct invoicing/jurisdiction terms do not leak into Fiverr orders.

---

## 4. Triage Sequence for `sar-pm`

1. **Routine "Can you sign an NDA?" inquiry (Turn 1):**
   * Confirm upfront that yes, we have a standard Scientific Services Agreement tailored to our solo scientific consulting workflow.
   * Set expectations plainly (encrypted personal workstation under Fiverr marketplace policies, encrypted backups, commercial AI tools for analytic review, third-party Fiverr/Zoom platform storage realities, and a public portfolio with release options A through D) and share `nda-baseline.md`.
2. **Client requests specific workflow accommodations or full portfolio omission (Turn 2):**
   * Keep portfolio release choices (`Options A-D`) within Section 4 of `nda-baseline.md`.
   * For operational restrictions (Clauses 1 to 3) or full stealth portfolio omission (Clause 4), append the matching module(s) from `nda-addon-clauses.md`, record them in the Scope Lock, and apply the corresponding "corporate tax" adjustment.
3. **Client demands out-of-scope work, academic fraud, or false compliance certifications:**
   * Decline cleanly and close the thread (`@SAR-DROP`).
