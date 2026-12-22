---
name: indication-landscape-initiate
description: "Map the treatment landscape of one indication with Rhizome AI: approved products and Phase 1 to 3 assets, with sponsor, target and modality, phase, designations, endpoints, primary completion dates, patents and loss of exclusivity, SEC catalysts and CMS spend, from regulators' records, trial registries, SEC filings and CMS data. Delivered as a Word landscape report with a multi-tab Excel pipeline tracker. Use when the user asks for a landscape, pipeline map, competitive landscape or initiation-style report on a disease or indication, e.g. \"landscape of Parkinson's disease therapies\" or \"pipeline tracker for lupus nephritis\". Not for one named asset."
---

# Indication landscape

Every approved product and clinical-stage asset in one indication, from regulators' own records, trial registries, SEC filings and CMS data, through Rhizome.

## 1. Scope first

Ask once, in one message, for whatever the user hasn't already said:

- **Indication**: the disease, and the population or line of therapy if it matters (e.g. second-line, pediatric).
- **Modalities**: all, or a filter such as small molecules, antibodies, cell and gene therapies.
- **Markets**: the US, EU, UK, Canada and Australia unless the user names others.
- **Format**: a Word (.docx) landscape report with a multi-tab Excel (.xlsx) pipeline tracker, or an answer in chat.

If the user wants you to go ahead without answering, use all modalities, the default markets and the report with tracker, and say so.

## 2. Send it to Rhizome

1. Call `rhizome_conversation_message` with the user's request in their words plus the scope they chose, e.g. "Landscape of approved and Phase 1-3 MASH therapies, all modalities, covering the US, EU, UK, Canada and Australia, as a Word report with a multi-tab Excel pipeline tracker." Don't add sub-questions, column lists or sources to check: Rhizome plans the research itself.
2. If Rhizome answers with a clarifying question, ask the user and send the reply with the same `conversation_id`.
3. Call `rhizome_conversation_wait` with the `conversation_id` until the status is `completed`. A landscape takes several minutes; don't answer from your own knowledge in the meantime.
4. Show the result with `rhizome_conversation_display`: the cited answer, its sources and the generated files. Call `rhizome_conversation_read` only when you need the text, for example to summarize it or to fetch a generated file.

## 3. After the landscape

- Say in one line which requested markets the cited sources cover and which they don't.
- Follow-ups on the same indication (another modality, one sponsor's assets) go to `rhizome_conversation_message` with the same `conversation_id`.
- Offer once to watch the indication. If the user agrees, call `rhizome_alert_create` with a prompt naming the indication and the document kinds, e.g. "New approvals, designations, label changes, complete response letters and Phase 2-3 trial registrations in MASH".

## Markets

- Some regulators' and registries' documents (Japan, China, South Korea, Brazil and other Asia-Pacific and Latin American markets) aren't available on every account. When Rhizome's answer says a requested market is outside this account, leave it out and carry on. Don't retry, and don't fill the gap from the web or your own knowledge.

## Rules

- Regulatory facts come from Rhizome. Don't blend in web search results or your own knowledge; if Rhizome found nothing on a point, say so.
- Keep Rhizome's [N] source links in anything you write from its answer. When the user asks where a claim comes from, call `rhizome_citation_display` with its [N].
- Counts and complete lists come from `rhizome_conversation_message`, never from counting `rhizome_search` results.
- Create and manage alerts with the `rhizome_alert_*` tools, not through `rhizome_conversation_message`.
