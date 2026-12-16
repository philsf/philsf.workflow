---
name: fiverr-chat-cleaner
description: Clean, reformat, and standardize raw text exports, chats, order logs, requirements, custom offers, and reviews copied from Fiverr into clean Markdown for personal archival. Use when the user pastes raw Fiverr chat logs, order details, or requests reformatting/cleaning of Fiverr platform interactions.
---
# Fiverr Chat Cleaner

Reformat all incoming raw clipboard text exports from Fiverr (chats, order logs, requirements, custom offers, and reviews) into clean, standardized Markdown for personal archival.

## When to Use

  * When raw text pasted from Fiverr (chats, order history, requirements, custom offers, or reviews) needs cleaning and formatting.
  * When archival-quality Markdown structure is required for Fiverr interactions.

## Core Directives

1.  Verbatim Text: Keep human-written text 100% verbatim. Do not rewrite, summarize, or fix typos or grammar.

2.  Entity Normalization: Standardize `P`, `Me`, and `philsf79` to **`Phil`**. Keep client usernames exactly as written.

3.  Timestamps & Dates: Convert timestamps to `DD MMM YYYY, HH:MM`. Infer missing years relative to current year.

4.  Clean UI Artifacts & Preserve Deleted Messages: Strip platform UI noise (such as "Online", "Deliver Now", "Read more", "Download All", "View order", or circular avatar initials). Because Fiverr renders "Message deleted" as a non-selectable visual badge, deleted messages appear in clipboard text as empty sender/timestamp blocks with no body text or attachments. By default, always preserve each interior empty sender/timestamp stub (enclosed between two complete messages) using its normalized header (`### Sender | DD MMM YYYY, HH:MM`) followed by `> *Platform Notice: Message deleted*` (unless the user passes `--strip-deleted` or explicitly asks to omit deleted messages). If an empty sender/timestamp header appears at the very start or end boundary of a pasted excerpt without user confirmation that it was deleted, strip the incomplete header and add a brief post-transcript warning that it may reflect a copy-paste selection cutoff rather than a deleted message.

5.  Custom Offers & Deliveries: Enclose Custom Offers between horizontal rules (`---`) with bold metadata bars. Use `#### Order Delivery #N` for deliveries.

6.  Reviews: Format star ratings as `★★★★★ (5.0)` and render metric breakdowns in a 2-column Markdown table.

7.  Output Execution: When raw Fiverr text is provided, execute the reformatting pass directly without introductory prose.
