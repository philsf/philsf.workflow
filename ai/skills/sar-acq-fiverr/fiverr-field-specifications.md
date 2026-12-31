# Fiverr Field Character Limits
# File: fiverr-field-specifications.md
# Author: Felipe Figueiredo
# Created: 2026-01-20
# Last update: 2026-12-11

---

# Fiverr Field Character Limits

- Service Title: 80
- Package Title: 35
- Package Description: 100
- Extra Title: 20
- Extra Description: 500
- Service Description: 1200
- FAQ Question: 150
- FAQ Answer: 300
- Requirement Question: 400
- Custom offer description: 1500
- Chat message: 2500

Custom extras: max 6
FAQs: max 10

Verified as of 2026-01-20. Limits may change in the future.

# Fiverr Field Rendering Restrictions

To the user's knowledge, "Service Description" is the only field in Fiverr that renders formatted text (bold, italics, etc).
All other fields render content in pure text (UTF-8 enabled), which means markdown code is presented as is.

Most fields will preserve whitespaces, so it is possible to use informal structure, like a bulleted list (chat messages and custom offer description fields are examples of this).
Chat messages will trim trailing whitespace, so excess whitespace before the first character or after the last character will be removed when the message is sent.
It is presumed that other fields will trim trailing whitespace as well, but that is not a confirmed fact (needs client view to confirm).

Some fields have additional restrictions: FAQs will lump all content into a single block of text, so content needs to be planned around a single paragraph final render.
Whitespaces used for structure or clarity are visible internally only (e.g., in "Edit field" mode).
It is presumed that other client-facing fields behave like this as well, like Requirement Questions, but that is not a confirmed fact (needs client view to confirm).

Some fields start with a hardcoded "I will" prefix (specifically: Service Title and Custom Extra Descriptions, except for "Extra Fast Delivery").
Where a hardcoded "I will" prefix applies, the character limit counts only the user-entered field string and excludes the prefix.
