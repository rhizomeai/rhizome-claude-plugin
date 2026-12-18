---
name: global-biotech-pathway
description: "Plan a multi-country clinical trial or global registration for a drug or biologic with Rhizome AI: per country, the CTA/IND route, ethics review, gene technology and human genetic resources rules, expedited and orphan designations, pediatric obligations, bridging or ethnic data needs and timelines, with the differences between regulators highlighted, as an Excel matrix. Use when the user asks to compare regulatory requirements across two or more countries for a multi-regional trial or an NDA/BLA/MAA filing strategy. Not for one country's single rule, and not for medical devices."
---

# Global biotech pathway

A country-by-country matrix for starting a multi-regional trial or filing in several markets, with the points where regulators diverge called out, built from each regulator's own documents through Rhizome.

## 1. Scope first

Ask once, in one message, for whatever the user hasn't already said:

- **Modality**: small molecule, biologic, cell or gene therapy, vaccine, or other.
- **Stage**: starting a multi-regional trial (CTA/IND, ethics, import, gene technology rules) or registration (NDA/BLA/MAA and local equivalents, designations, pediatric plans, bridging data).
- **Markets**: the countries to compare. The US, EU, UK, Canada and Australia unless the user names others.
- **Format**: an Excel (.xlsx) matrix with one row per country, or an answer in chat.

## 2. Send it to Rhizome

1. Call `rhizome_conversation_message` with the user's request in their words plus the scope they chose, e.g. "Compare CTA, ethics and gene technology requirements for starting a phase 2 AAV gene therapy trial in the US, EU, UK, Australia and Japan. Excel matrix, one row per country." Name every market the user asked for. Don't add sub-questions or a list of rules to check: Rhizome plans the research itself.
2. If Rhizome answers with a clarifying question, ask the user and send the reply with the same `conversation_id`.
3. Call `rhizome_conversation_wait` with the `conversation_id` until the status is `completed`. Don't answer from your own knowledge in the meantime.
4. Show the result with `rhizome_conversation_display`.

## 3. Markets

- Rhizome has its own documents for the US, EU, UK, Canada, Australia, New Zealand, Germany and Switzerland on every account. Documents for Japan, China (including human genetic resources rules), South Korea, Taiwan, Brazil, Argentina, India, South Africa, Israel and Türkiye aren't available on every account.
- When Rhizome's answer says a requested market is outside this account, keep that market out of the matrix. Don't retry, and don't fill it from the web or your own knowledge.
- End with one line listing which requested markets the matrix covers and which it doesn't.

## Rules

- Regulatory facts come from Rhizome. Don't blend in web search results or your own knowledge; if Rhizome found nothing on a point, say so.
- Keep Rhizome's [N] source links in anything you write from its answer. When the user asks where a requirement comes from, call `rhizome_citation_display` with its [N].
- Counts and complete lists come from `rhizome_conversation_message`, never from counting `rhizome_search` results.
