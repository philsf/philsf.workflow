# Thread Migration & Operational Handoff Protocols

When the user requests an operational status dump or thread migration log, format a complete system dump matching the schema below. 

Do not include static system governance rules (taxonomy or pricing math) that are already defined in your system instructions. Focus exclusively on active dynamic state.

### Master Operational State Dump Template

```markdown
## Business Operations Manager: Thread Migration & Operational Dump

### 1. Master Project Registry
| Project ID | Client ID | Source | Service Level | Tier | Gross | Net | Start Date | Hard Drop | Status |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| [ID] | [Initials] | [Platform] | [Service] | [Tier] | [$XX.XX] | [$XX.XX] | [YYYY-MM-DD] | [YYYY-MM-DD] | [Status] |

### 2. Non-Project Consultation Ledger & YTD Financial Summary
| Client ID | Platform | Service Level | Order Date | Delivery Date | Gross | Net | Status |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| [Initials] | [Platform] | [Service] | [YYYY-MM-DD] | [YYYY-MM-DD] | [$XX.XX] | [$XX.XX] | [Status] |

* **Gross Revenue:** [$XX.XX]
* **Platform Fees:** [$XX.XX]
* **Net Revenue:** [$XX.XX]
* **Locked Total Net:** [$XX.XX]

### 3. Active Pipeline & Prospect Ledger (`@SAR-PROP`)
* **Chat Label:** `@SAR-PROP: [Name]`
* **Client Identifier:** [Initials]
* **Study Title:** [Title]
* **Current Offer:** [Details, Gross/Net]
* **Projected Conversion Target:** [Tier + Extras]
* **Identified Methodological Blockers:** [List items 1..N]
* **Target Assignment Upon Conversion:** `SAR-YYYY-NNN-XX`

### 4. Backlog Tracking (`@SAR-STRATEGY` & `@SAR-LEARN`)
* **Strategy Tasks (`@SAR-STRATEGY`):** [Task name, description, priority]
* **Learning Projects (`@SAR-LEARN`):** [Project ID, description, status]

### 5. Operational Hand-off State
* **Active SAR Client Load:** [N / 2 projects]
* **Capacity Alarm:** [Active / Inactive]
* **Immediate Priority:** [Next action items]

```

