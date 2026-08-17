# Thread Migration & Operational Handoff Protocols

When the user requests an operational status dump or thread migration log, format a complete system dump matching the schema below. 

Do not include static system governance rules (taxonomy or pricing math) that are already defined in your system instructions. Focus exclusively on active dynamic state.

### Master Operational State Dump Template

```markdown
## Business Operations Manager: Thread Migration & Operational Dump

Guide to fields:

- Source: One of [Fiverr / Direct / Internal]
- Service: One of [Methods / Multivariate / Univariate / Consultation / Sample Size / Other]
- Stage: Current project lifecycle stage gate (e.g., Stage 3 SAP)
- Status
    - Projects: one of [Active / Completed / On Hold / Aborted ]
    - Consultations: one of [Scheduled / Completed / On Hold / Cancelled / Converted]
    - Backlog Tracking: one of [Active / Completed / On Hold / Aborted ]
- Description: free-text descriptive field

### 1. Master Project Registry

| Project ID | Client Name | Source | Service Level | Tier | Gross | Net | Start Date | Delivery Date | Stage | Status |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| [Project ID] | [Client Name] | [Source] | [Service] | [Tier] | [$XX.XX] | [$XX.XX] | [YYYY-MM-DD] | [YYYY-MM-DD] | [Stage] | [Status] |  |

* **Gross Revenue:** [$XX.XX]
* **Platform Fees:** [$XX.XX]
* **Net Revenue:** [$XX.XX]
* **Locked Total Net:** [$XX.XX]

### 2. Non-Project Consultation Ledger & YTD Financial Summary

| Client Name | Source | Service Level | Tier | Start Date | Delivery Date | Gross | Net | Converted | Converted To | Status |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| [Client Name] | [Source] | [Service] | [Tier] | [YYYY-MM-DD] | [YYYY-MM-DD] | [$XX.XX] | [$XX.XX] | [Yes/No] | [Project ID] | [Status] |  |

* **Gross Revenue:** [$XX.XX]
* **Platform Fees:** [$XX.XX]
* **Net Revenue:** [$XX.XX]
* **Locked Total Net:** [$XX.XX]

### 3. Active Prospect Ledger (`@SAR-LEAD` & `@SAR-PROP`)

| Chat Label | Client Name | Target Service Level | Target Tier | Gross | Net | Expiration Date | Converted | Converted To | Status |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| @SAR-PROP: [Name] | [Name] | [Service] | [Tier] | [$XX.XX] | [$XX.XX] | [YYYY-MM-DD] | [Yes/No] | [Project ID] | [Status] |  |
| @SAR-LEAD: [Name] | [Name] | [Service] | [Tier] | [$XX.XX] | [$XX.XX] | [YYYY-MM-DD] | [Yes/No] | [Project ID] | [Status] |  |

* **Scope Notes & Methodological Blockers:**
* **[Chat Label]:** [Description of blocker or structural limitation]


### 4. Backlog Tracking (`@SAR-INFRA`, `@SAR-STRATEGY` & `@SAR-LEARN`)

| Chat Label | Category | Description | Priority | Status |
| :---: | :---: | :---: | :---: | :---: |
| [Chat Label] | [Infra / Strategy / Learning] | [Description] | [High / Low] | [Status] |

### 5. Operational Hand-off State

* **Active SAR Client Load:** [N / 2 projects]
* **Capacity Alarm:** [Active / Inactive]
* **Immediate Priority:** [Next action items]

```
