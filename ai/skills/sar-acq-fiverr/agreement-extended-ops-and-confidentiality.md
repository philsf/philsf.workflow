<!--
# Standard Agreement on Fiverr Channel (extended workflow explanations)
# File: agreement-extended-ops-and-confidentiality.md
# Author: Felipe Figueiredo
# Created: 2026-12-12
# Audience: Academic/standard engagements
-->

Project information already shared in earlier Fiverr messages remains governed by Fiverr's Terms of Service (Section 8.10; see Section "Deliverables and Intellectual Property") and is covered prospectively by Part A from signature; the operational terms below apply prospectively from signature.

# Client Data, Confidential Information, and Exclusions

**"Confidential Information"** means non-public Client and project-specific information provided through Fiverr chat, Fiverr-integrated Zoom recordings, or attached files, and Deliverables (as defined in Section 8) or other materials created by Consultant for Client to the extent they reflect that information (noting that storage of those channels follows third-party platform policies per Standard Agreement, Section 1, *Governance and Platform Terms*, and excluding the tools described in Sections 4 and 5 below).
Consultant will use Confidential Information solely to scope and perform the services required for the Engagement and will not disclose it to third parties, except through the tools and platforms described in the Standard Agreement and Sections 4 and 5, or where required by law.

Confidential Information excludes information that is public, previously known, lawfully received from others, independently developed, or consists of established biostatistical and epidemiological methods, standard study designs and modeling approaches, and unaided residual know-how.
If a court order, subpoena, or other binding legal demand requires Consultant to disclose Confidential Information, Consultant will disclose only what is required and notify Client in advance where legally allowed, or promptly afterward if prior notice is prohibited.

# Tools, Storage and Data Protection

All statistical analyses are executed locally primarily in R (https://www.r-project.org/), or similar.
Raw Client Data is stored primarily on local hardware, using encryption in primary laptop storage media.
Routine backups and sync of working folders may exist,
<!-- using encryption, -->
and may be stored in removable drives or commercial cloud storage.

Project scripts and document source files (in Markdown/Quarto/Rmd formats or similar) are managed in standard version control repositories (GitHub or similar) set to Private by default.

The Client's raw data files are explicitly excluded from standard cloud version control repositories.
Operational rules and computer instructions (e.g., `.gitignore` configurations) strictly prevent raw data files from being committed or pushed to remote repositories.
The project sub-directory containing raw data is managed by a separate local git repository, which prevents unwanted changes to raw data or file corruption.
These storage controls apply to the Consultant's working environment, while files transmitted through external communication platforms remain governed by third parties.

The Consultant may utilize commercial Artificial Intelligence models as an analytic brainstorming partner and internal quality reviewer.
Descriptions of study designs, aggregate summary metrics, and draft text may be processed through AI tools for methodological discussion and quality control.
Consultant uses commercial AI tools on standard individual or consumer-level subscription tiers, which may not include enterprise-level contractual "no training" or "no disclosure" guarantees.

Client acknowledges the tooling limitations described above and is responsible for determining whether they are compatible with its requirements.

## Data Handling and Retention

<!-- Adjusting **Section "Tools, Storage and Data Protection"** of the Standard Agreement, Consultant maintains local disk encryption, commits no Confidential Information to public repositories, and enables multi-factor authentication on primary accounts where supported by the provider. -->

As part of standard operations, Consultant retains: (a) private Git history and project source files (which already exclude Client Data, as described in section "Tools, Storage and Data Protection") for reproducibility across project milestones; (b) final deliverables, invoices, and written approvals for tax, audit, and dispute records; (c) platform logs, chat records, and Zoom recordings governed by third-party platform policies (see Standard Agreement, Section 1, *Governance and Platform Terms*); and (d) routine rolling backups.
Because items (a) to (d) reside in platform records, rolling backups, and version-control history, they cannot be subject to selective deletion or written removal certification.

Retained records within Consultant's control (items (a), (b), and (d)) are kept private under the security and storage safeguards described in the Standard Agreement (including disk and backup encryption and private-by-default version control), and are used strictly for the operational purposes stated above.
All additional confidentiality and non-disclosure guarantees in this Addendum (including Part A's non-disclosure covenant and term, the account-hygiene controls above, and Section 7's surviving no-public-reference restriction) apply alongside those safeguards.

## Notice and Cure Period
Before asserting a breach of a curable retention or tooling term, the notifying party will provide written notice describing the issue in reasonable detail and allow **fifteen (15) business days** to cure it (without extending the time to contain an ongoing disclosure).
An unintentional public-release breach under Section 7 will be cured by removal within at most two (2) business days of written notice.

# Scope and Objective Findings

The technical scope, methods, and required inputs for each milestone are governed strictly by the corresponding accepted Fiverr order.
Objective scientific findings (including negative, null, or inconclusive results) fulfill the contracted scope.

# Signatures

Execution below confirms mutual acceptance of the *Scientific Services Agreement* and Part A of this *Addendum*; Part B applies to each accepted Fiverr order as stated above.
Written confirmation in Fiverr chat accompanies the signed set.

| | Client | Consultant |
| :--- | :--- | :--- |
| **Legal Entity** | | FF Consultoria em Bioestatística e Epidemiologia |
| **Tax ID** | | CNPJ: 42.154.074/0001-22 |
| **Representative** | | Felipe Figueiredo, PhD |
| **Title** | | Owner |
| **Fiverr Handle** | | philsf79 |
| **Signature** | \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_ | \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_ |
| **Date** | \_\_\_\_\_\_\_\_\_\_ | \_\_\_\_\_\_\_\_\_\_ |
