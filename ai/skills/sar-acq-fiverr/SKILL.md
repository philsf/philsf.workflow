---
name: sar-acq-fiverr
description: Declarative acquisition channel specification for Fiverr engagements in a solo biostatistics and clinical epidemiology consultancy. Loaded by sar-pm whenever drafting Fiverr chat replies, custom offers, or proposals, enforcing plain-ASCII formatting and character limits, citing platform fee facts, or checking platform storefront expectations.
---

# SAR Fiverr Acquisition Channel (`sar-acq-fiverr`)

Declarative reference skill encapsulating Fiverr platform rules, commercial fee structure, formatting constraints, character limits, and canned client communication templates. Functions as a background dependency loaded by task skills (`sar-pm`) whenever handling Fiverr-originated leads or orders, isolating platform mechanics from core commercial workflows and service catalogs.

## Owned Reference Attachments

Inspect this skill's attached files dynamically so date-suffixed updates propagate automatically:

- **Fiverr Field Character Limits Reference:** Governs maximum character lengths for chat messages, custom offer descriptions, service/package/extra titles and descriptions, FAQs, and requirement questions, as well as maximum custom extras and FAQs per gig.
- **Client Chat Templates (`client-chat-templates*.md`):** Stores pure, ready-to-paste quick-response copy organized by lifecycle stage. Use the Quick-Response Routing Table below to select the right template before reading or extracting copy.
- **Fiverr Alpha NDA Suite (`nda-baseline.md`, `nda-addon-clauses.md`, `nda-rationale.md`):** Governs baseline confidentiality under Fiverr Terms of Service (Section 8.10), optional Scope-Locked NDA add-on clauses (including AI processing restrictions and post-delivery data purge), marketplace storage framing, and pre-order portfolio visibility options (`Options A-D`).

## Platform Mechanics & Commercial Rules

- **Platform Fees (facts only):** Fiverr deducts a 20% service fee from gross order value. Fiverr routes wire transfers through Payoneer, which charges a flat US$3 fee per wire transfer. Do not compute net revenue, apply multipliers, or convert currency; financial calculations belong to the dashboard.
- **Strict Plain-ASCII Output (Zero Markdown Rendering):** Fiverr chat boxes, custom offer descriptions, and order delivery fields render plain text only and do not parse Markdown. Format all client-facing Fiverr text using pure ASCII characters (straight quotes and standard hyphens rather than smart quotes, en-dashes, or em-dashes) and flush-left lines, blank line breaks, or simple single-level hyphens/asterisks without leading spaces, avoiding Markdown bold, italics, headers, blockquotes, or indented nested lists.
- **Username Placeholder Convention:** Use `{username}` in greeting and follow-up templates while the client's actual name is unknown, replacing it once they share their real name in chat.
- **Consultation Scheduling & Integrated Video Policy:** External calendar links are used strictly to coordinate availability across time zones. Conduct all Fiverr consultation calls directly through Fiverr's integrated Zoom feature on the order page so the video session is recorded automatically for archival delivery, and note the 7-calendar-day scheduling window on consultation offers.
- **Seller Credentials & Academic Integrity Policy:** When addressing price objections or student assignment requests, align with vetted seller positioning (Fiverr Pro and Top Seller) and Fiverr Community Standards prohibiting completing graded academic homework or assignments on a student's behalf. Use the hard decline (`homework deny`) by default while the Tutoring service is paused.
- **Storefront Expectation Alignment:** For Fiverr-originated clients, cross-check published gig descriptions and FAQs in `sar-catalog` so proposed terms and deliverables match storefront promises.
- **Confidentiality & Alpha NDA Suite:** When a Fiverr prospect asks about confidentiality or an NDA, read `nda-baseline.md`, `nda-addon-clauses.md`, and `nda-rationale.md`. Frame baseline protection around Fiverr Terms of Service (Section 8.10) plus local R execution and `.gitignore` isolation, advise de-identified dataset uploads, and offer Scope-Locked add-on clauses and Portfolio `Options A-D` without promising off-platform legal redlines by default.

## Quick-Response Routing Table

Templates live as pure message copy in `client-chat-templates*.md`. Select by `Template Heading` and cite the exact `Fiverr Label` when recommending a quick response to the user.

- **Edit modes:** `verbatim` (paste as-is), `drop-and-bridge` (paste as-is, adding 1-2 project-specific sentences before or after to maintain conversational flow), `fill-slots` (replace placeholders such as `{username}` or summary bullets).
- **Filesystem-aware agents:** Extract a single template without reading the full file using:
  `awk -v h="### <Template Heading>" '$0 == h {f=1; print; next} /^##/ {f=0} f' client-chat-templates*.md`

| Section / Template Heading | Fiverr Label | Surface | Edit Mode | Status | Trigger & Guardrail |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **1. Pre-Sale: Intake & Lead Qualification** | | | | | |
| Initial response | `initial response` | Chat | drop-and-bridge | battle-tested | First reply to a new lead; invite details and offer portfolio samples. |
| Pre-sale follow-up | `follow up` | Chat | drop-and-bridge | battle-tested | Closing-bell last attempt to revive a ghosted pre-sale lead. |
| Request project overview | `please explain` | Chat | verbatim | battle-tested | Lead dumps files with zero context (used even at desktop as a social buffer to force dialogue; disengage if they reply "just read the file"). |
| **2. Pre-Sale: Service Routing & Scope Framing** | | | | | |
| Univariate ack | `univariate` | Chat | drop-and-bridge | battle-tested | Scope/service pointer for group comparisons. Custom offers are used 99% of the time; clients rarely read FAQs unless pointed to a specific item. |
| Multivariate ack | `multivariate` | Chat | drop-and-bridge | battle-tested | Scope/service pointer for statistical modeling. Same custom-offer and FAQ caveat as `univariate`. |
| SAP / Methods ack | `[new] SAP` | Chat | drop-and-bridge | untested | Recommend Simplified vs. Full SAP; point client to the FAQ comparison and offer portfolio samples. |
| Pre-order requirements (skipping consultation) | `requirements` | Chat | verbatim | battle-tested | Only when a lead explicitly declines the methods consult; previews the self-specification burden (shared across Uni and Multi gigs). |
| **3. Pre-Sale: Objections, Boundaries & Declines** | | | | | |
| Pricing objection (EN) | `expensive` | Chat | verbatim | battle-tested | Last-effort conversion on severe budget mismatch; signals a likely LOST lead. |
| Pricing objection (PT) | `expensive (pt)` | Chat | verbatim | battle-tested | Portuguese equivalent of `expensive`; same likely-LOST signal. |
| Out of domain | `not my area` | Chat | verbatim | battle-tested | Polite decline for non-medical or non-epidemiology inquiries. |
| Homework: hard decline | `homework deny` | Chat | verbatim | battle-tested | Default academic-integrity decline; standalone, cites Fiverr policy. |
| Homework: tutoring pivot | `homework` | Chat | verbatim | paused | Turn 1 counter-offer. Do not recommend while Tutoring gig is disabled. |
| Homework: policy excerpt | `homework 2` | Chat | verbatim | paused | Turn 2 follow-up only (opens with "Besides,"). Do not recommend cold or while Tutoring gig is disabled. |
| **4. Consultation Lifecycle** | | | | | |
| Consultation pitch (paid) | `Consultation charge` | Chat | drop-and-bridge | battle-tested | Default consult pitch for standard clients. |
| Consultation pitch (rebated) | `Consultation free` | Chat | drop-and-bridge | battle-tested | Exception only: budget-constrained students/academics (pay-it-forward criteria, subject to realistic scope/budget floor). |
| Consult order description | `Consult Order Description` | Offer box | verbatim | battle-tested | Standard consult custom offer text (includes 7-calendar-day booking policy). |
| Consult order accepted | `Consult order accepted` | Chat | fill-slots | battle-tested | Send immediately after order placement; calendar link is for timezone coordination only, actual call runs on Fiverr Zoom. |
| Consult delivery | `Consult delivery` | Delivery modal | fill-slots | battle-tested | Fill summary bullets. Assumes follow-up analysis offer (strip closing paragraph in rare `CONSULT-ONLY` cases). |
| **5. Governance: Confidentiality & Portfolio** | | | | | |
| Portfolio permission | `portfolio permission` | Chat | verbatim | legacy | Previously used for pre-sale privacy questions. Being superseded by upfront Scope Lock + Standard Agreement. |
| **6. Execution & Delivery Lifecycle** | | | | | |
| Analysis delivery | `Delivery` | Delivery modal | drop-and-bridge | battle-tested | Standard SAR delivery with closing Zoom invite and opt-out portfolio PS (PS will update once Scope Lock captures portfolio choice upfront). |
| Post-delivery review window | `[new] review time-frame` | Chat | verbatim | untested | Client asks for more than 3 days to review; explains 5-day extension vs. closing order. |

## When to Load This Skill

Task skills load `sar-acq-fiverr` and read its attached files whenever performing any of the following operations:

- **`sar-pm`:** Drafting Fiverr chat replies, adapting quick-response or NDA/confidentiality templates, embedding Scope-Locked NDA clauses, and validating character counts before pasting proposals or custom offer descriptions into Fiverr UI.
