<!--
# Fiverr NDA Baseline
# File: nda-baseline.md
# Author: Felipe Figueiredo
# Created: 2026-12-12
# Last update: 2026-12-16

---

NOTE: this placeholder is an alpha release, to be stress-tested.
Alpha development of this reference file was be conducted within a real-world client negotiation PM thread.
If the prospect client reviews and reacts to it, client's feedback will be inforporated into a Beta release that will be incorporated into the skill git versioning.
In the scenario that the prospect client ghosts, stress-testing from alpha to beta will be conducted in a debate with a Panel of LLMs.
-->

# SCIENTIFIC SERVICES AGREEMENT

This Agreement clarifies confidentiality, operational security, intellectual property boundaries, and portfolio release options for the scientific consulting service delivered under Fiverr Order context.

## 1. Governance and Platform Terms

This scientific service and all associated interactions are strictly governed by the standard Fiverr Terms of Service (https://www.fiverr.com/legal-portal/legal-terms/terms-of-service) and the supplemental Fiverr Pro Terms of Service (https://pro.fiverr.com/legal-portal/legal-terms/terms-of-service).
The Consultant holds verified Fiverr Pro status.

Core service scope, platform fees, platform processing, deliverables, revisions, cancellations, refunds, and dispute resolution are handled exclusively through the Fiverr platform.

Neither party will process payments for scientific services within the scope of this project outside the Fiverr platform.

Files transmitted through Fiverr messaging or order pages, as well as recordings from Fiverr-integrated Zoom meetings, are subject to third-party platform storage beyond either party's deletion control.

## 2. Deliverables and Intellectual Property

The Client retains full ownership of all raw study datasets, proprietary study designs, patient information, and primary research findings ("Client Data").
Fiverr’s confidentiality rule (Section 8.10) applies to Client Data and any other information the Client provides.

The Consultant retains ownership of pre-existing templates, script libraries, R code, algorithms, workflows, and general analytical know-how.
The Consultant owns the copyright in the documents developed, authored and delivered in the scientific service.

Upon final order completion and delivery acceptance, the Client receives a perpetual, non-exclusive, irrevocable, worldwide license to use, modify, publish, and distribute contents of the final delivered scientific service, including but not limited to text contained in documents, figures and tables produced during the development of the analysis.

## 3. Tools, Storage and Data Protection

All statistical analyses are executed locally primarily in R (https://www.r-project.org/), or similar.
Raw Client Data is stored primarily on local hardware, using encryption in primary laptop storage media.
Routine backups and sync of working folders may exist, using encryption, and may be stored in removable drives or commercial cloud storage.

Project scripts and document source files (in Markdown/Quarto/Rmd formats or similar) are managed in standard version control repositories (GitHub or similar) set to Private by default.

The Client's raw data files are explicitly excluded from standard cloud version control repositories. Operational rules and computer instructions (e.g., `.gitignore` configurations) strictly prevent raw data files from being committed or pushed to remote repositories.
The project directory containing raw data is managed by a separate git versioning repository, which prevents unwanted changes to raw data or file corruption.
These storage controls apply to the Consultant's working environment, while files transmitted through external communication platforms remain governed by third-parties.

The Consultant may utilize commercial Artificial Intelligence models as an analytic brainstorming partner and internal quality reviewer.
Descriptions of study designs, aggregate summary metrics, and draft text may be processed through AI tools for methodological discussion and quality control.

## 4. Portfolio Release and Confidentiality Options

The Consultant maintains a public portfolio of completed clinical epidemiology and statistical consulting work, which is presented during prospective client interactions to demonstrate methodological rigor and report quality.
The Client may choose whether the delivered PDF documents are released for public consumption in the Consultant's portfolio and how much project metadata is displayed, as described below.

### Required Baseline Metadata

All portfolio entries include minimal completion metadata (equivalent to a standard CV line), as proof of work completion:

* **Document Title**
* **Completion Date**
* **Methodological Classification:** Broad methodology labels (e.g., cross-sectional, longitudinal cohort, survival analysis, case-control)

Unless explicitly prohibited by the Client, portfolio entries may include basic academic context:

* **Client Information:** Client name and base location (Country or academic institution).
* **Study Scope:** Primary research objectives and brief background context.

### Portfolio Policy

The delivery of a scientific service consists of one or more documents in both PDF and DOCX formats.
This could include a Statistical Analysis Report (SAR), a SAP or a technical report.

The Client designates one of the following options, at any time prior to final order delivery:

* **Option A: Public Document:** Portfolio entry is published upon project completion along with the PDF of the final deliverable(s).
* **Option B: Delayed Document:** Portfolio entry is published upon completion with baseline metadata only.
Full PDF document release is deferred until a specified date or public study milestone: `[Date or Milestone]`.
* **Option C: Redacted Document:** Portfolio entry is published using a redacted PDF version (with sensitive variables, institution names, or proprietary labels masked, as reqeusted and confirmed via Fiverr chat).
* **Option D: Restricted:** No PDF document will be published.
The entry is limited to project metadata, as proof of work completion.

### Default Selection and Reversion Terms

1. **Default Rule:** If no release option is explicitly selected by the Client prior to approval of the final delivery, the project defaults to **Option A (Public Document)**.
2. **Modifications:** The Client may request to alter the release option at any time via Fiverr messaging, including after delivery.
The Consultant will execute requested portfolio status changes promptly.
3. **Limitation of Liability:** If the Client retroactively converts a published document to a confidential status, the Consultant will remove the file from the portfolio web platform.
The Consultant is not liable for third-party indexation or downloads that occurred while the document was legitimately public.

## 5. Signatures

**Service Provider**

Name: Felipe Figueiredo  
E-mail address: _____________________________  
Signature: ________________________________  
Date: ___________________


**Client**

Name: __________________________________  
E-mail address: _____________________________  
Signature: ________________________________  
Date: _______________________
