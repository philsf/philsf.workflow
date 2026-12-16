---
name: sar-acq-fiverr
description: Declarative acquisition channel specification for Fiverr engagements in a solo biostatistics and clinical epidemiology consultancy. Loaded by sar-pm whenever drafting Fiverr chat replies, custom offers, or proposals, enforcing plain-ASCII formatting and character limits, citing platform fee facts, or checking platform storefront expectations.
---

# SAR Fiverr Acquisition Channel (`sar-acq-fiverr`)

Declarative reference skill encapsulating Fiverr platform rules, commercial fee structure, formatting constraints, character limits, and canned client communication templates. Functions as a background dependency loaded by task skills (`sar-pm`) whenever handling Fiverr-originated leads or orders, isolating platform mechanics from core commercial workflows and service catalogs.

## Owned Reference Attachments

Inspect this skill's attached files dynamically so date-suffixed updates propagate automatically:

- **Fiverr Field Character Limits Reference:** Governs maximum character lengths for chat messages, custom offer descriptions, service/package/extra titles and descriptions, FAQs, and requirement questions, as well as maximum custom extras and FAQs per gig.
- **Client Chat Templates:** Provides canonical quick-response templates for initial greetings, paid vs. rebated consultation pitches, consultation order descriptions, order acceptance scheduling instructions, consultation delivery summaries, portfolio release permissions, fee objections, mobile file-explanation prompts, out-of-domain declines, academic integrity declines, and silent-order requirements.
- **Fiverr Alpha NDA Suite (`nda-baseline.md`, `nda-addon-clauses.md`, `nda-rationale.md`):** Governs baseline confidentiality under Fiverr Terms of Service (Section 8.10), optional Scope-Locked NDA add-on clauses (including AI processing restrictions and post-delivery data purge), marketplace storage framing, and pre-order portfolio visibility options (`Options A-D`).

## Platform Mechanics & Commercial Rules

- **Platform Fees (facts only):** Fiverr deducts a 20% service fee from gross order value. Fiverr routes wire transfers through Payoneer, which charges a flat US$3 fee per wire transfer. Do not compute net revenue, apply multipliers, or convert currency; financial calculations belong to the dashboard.
- **Strict Plain-ASCII Output (Zero Markdown Rendering):** Fiverr chat boxes, custom offer descriptions, and order delivery fields render plain text only and do not parse Markdown. Format all client-facing Fiverr text using pure ASCII characters (straight quotes and standard hyphens rather than smart quotes, en-dashes, or em-dashes) and flush-left lines, blank line breaks, or simple single-level hyphens/asterisks without leading spaces, avoiding Markdown bold, italics, headers, blockquotes, or indented nested lists.
- **Username Placeholder Convention:** Use `{username}` in greeting and follow-up templates while the client's actual name is unknown, replacing it once they share their real name in chat.
- **Consultation Scheduling & Integrated Video Policy:** External calendar links are used strictly to coordinate availability across time zones. Conduct all Fiverr consultation calls directly through Fiverr's integrated Zoom feature on the order page so the video session is recorded automatically for archival delivery, and note the 7-calendar-day scheduling window on consultation offers.
- **Seller Credentials & Academic Integrity Policy:** When addressing price objections or student assignment requests, align with vetted seller positioning (Fiverr Pro and Top Seller) and Fiverr Community Standards prohibiting completing graded academic homework or assignments on a student's behalf (offering tutoring services instead where appropriate).
- **Storefront Expectation Alignment:** For Fiverr-originated clients, cross-check published gig descriptions and FAQs in `sar-catalog` so proposed terms and deliverables match storefront promises.
- **Confidentiality & Alpha NDA Suite:** When a Fiverr prospect asks about confidentiality or an NDA, read `nda-baseline.md`, `nda-addon-clauses.md`, and `nda-rationale.md`. Frame baseline protection around Fiverr Terms of Service (Section 8.10) plus local R execution and `.gitignore` isolation, advise de-identified dataset uploads, and offer Scope-Locked add-on clauses and Portfolio `Options A-D` without promising off-platform legal redlines by default.

## When to Load This Skill

Task skills load `sar-acq-fiverr` and read its attached files whenever performing any of the following operations:

- **`sar-pm`:** Drafting Fiverr chat replies, adapting quick-response or NDA/confidentiality templates, embedding Scope-Locked NDA clauses, and validating character counts before pasting proposals or custom offer descriptions into Fiverr UI.
