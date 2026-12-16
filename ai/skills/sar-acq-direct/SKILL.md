---
name: sar-acq-direct
description: Declarative acquisition channel specification for Direct (off-platform) consulting engagements. Loaded by sar-pm whenever triaging, quoting, or locking Direct inquiries, enforcing standard invoice milestone schedules (50/40/10) and off-platform commercial conventions.
---

# SAR Direct Acquisition Channel (`sar-acq-direct`)

Declarative reference skill encapsulating commercial rules, invoicing milestone schedules, and scoping conventions for Direct (off-platform) client engagements. Functions as a background dependency loaded by task skills (`sar-pm`) whenever `Acquisition Source: Direct`, isolating off-platform billing and contracting mechanics from core workflows and service catalogs.

## Owned Reference Attachments

None in Phase 1. Future legal and NDA contract templates for Direct engagements will be attached here when expanded.

## Commercial & Invoicing Rules

- **Standard Invoice Milestone Schedule (50 / 40 / 10):** Unless negotiated otherwise in the Scope Lock, Direct engagements follow a three-installment billing schedule:
  - **50% Signal (Deposit):** Due upon Scope Lock acceptance and prior to starting Stage 1 / data intake.
  - **40% Delivery:** Due upon delivery of the primary contracted deliverable (SAP or SAR).
  - **10% Final Acceptance:** Due upon post-delivery review completion or final sign-off.
- **Currency & Pricing Basis:** Do not assume Fiverr USD catalog prices apply to Direct leads. Confirm the quoted currency and custom fee basis with the Principal Biostatistician before issuing a proposal, using `sar-catalog` tiers strictly as capability and effort baselines.
- **Governing Scope Document:** For Direct engagements, the signed or confirmed `Scope Lock` (`Part II: Formal Proposal & Scope Agreement`) governs deliverables, timelines, revisions, and exclusions rather than marketplace gig descriptions or FAQs.
- **Formatting Freedom:** Direct correspondence and proposals are not bound by Fiverr plain-ASCII or character-cap constraints; standard Markdown and compiled PDF deliverables apply.

## When to Load This Skill

Task skills load `sar-acq-direct` whenever performing any of the following operations:

- **`sar-pm`:** Triaging a Direct inquiry, drafting Direct quotes or proposals, setting payment terms in `Scope Lock Part II`, or pricing mid-project Scope Amendments for Direct clients.
