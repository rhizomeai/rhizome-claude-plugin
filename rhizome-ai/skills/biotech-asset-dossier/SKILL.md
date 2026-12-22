---
name: biotech-asset-dossier
description: "Build a cited regulatory dossier on one drug, biologic, drug target or competitor asset with Rhizome AI: approvals, review findings, labels, designations, pivotal trials, complete response letters, inspections, patents and exclusivities, SEC filings. Delivered as a Word brief with an optional Excel tracker, written for a regulatory strategy, clinical development, BD/investor or CMC/QA reader. Use when the user asks for a dossier, profile, brief, deep dive, competitive intelligence or everything regulators have published on a named asset, competitor product, target or mechanism, e.g. \"dossier on tirzepatide\" or \"competitor brief on KRAS G12C inhibitors for our BD team\". Not for a single regulatory question."
---

# Biotech asset dossier

A dossier on one subject, written from regulators' own documents through Rhizome: a drug or biologic, a target or mechanism (KRAS G12C, GLP-1), or a competitor's asset.

## 1. Scope first

Ask once, in one message, for whatever the user hasn't already said:

- **Subject**: the asset, target or competitor. For a target or mechanism, whether to cover approved products only or the clinical pipeline too.
- **Reader**, which sets the emphasis:
  - Regulatory strategy: approval history, pathways and designations, review issues, label, postmarketing requirements.
  - Clinical development: pivotal trial designs, endpoints, populations, what reviewers questioned.
  - BD / investor: status by market, upcoming milestones, patents and exclusivities, SEC disclosures.
  - CMC / QA: manufacturing sites, inspection outcomes, 483s and warning letters, CMC review issues.
- **Markets**: the US, EU, UK, Canada and Australia unless the user names others.
- **Format**: a Word (.docx) brief, optionally with an Excel (.xlsx) tracker, or an answer in chat.

If the user wants you to go ahead without answering, use regulatory strategy, the default markets and a Word brief, and say so.

## 2. Send it to Rhizome

1. Call `rhizome_conversation_message` with the user's request in their words plus the scope they chose, e.g. "Dossier on tirzepatide for a BD / investor reader, covering the US, EU, UK, Canada and Australia, as a Word brief with an Excel tracker." Don't add sub-questions, section lists or sources to check: Rhizome plans the research itself.
2. If Rhizome answers with a clarifying question, ask the user and send the reply with the same `conversation_id`.
3. Call `rhizome_conversation_wait` with the `conversation_id` until the status is `completed`. A dossier takes several minutes; don't answer from your own knowledge in the meantime.
4. Show the result with `rhizome_conversation_display`: the cited answer, its sources and the generated files. Call `rhizome_conversation_read` only when you need the text, for example to summarize it or to fetch a generated file.

## 3. After the dossier

- Say in one line which requested markets the cited sources cover and which they don't.
- Offer once to watch the subject for new documents. If the user agrees, call `rhizome_alert_create` with a prompt naming the subject and the document kinds, e.g. "New FDA and EMA approvals, label changes, complete response letters and inspection findings for tirzepatide".

## Markets

- Some regulators' documents (Japan, China, South Korea, Brazil and others, plus FAERS and Health Canada clinical study reports) aren't available on every account. When Rhizome's answer says a requested market is outside this account, leave it out and carry on. Don't retry, and don't fill the gap from the web or your own knowledge.

## Rules

- Regulatory facts come from Rhizome. Don't blend in web search results or your own knowledge; if Rhizome found nothing on a point, say so.
- Keep Rhizome's [N] source links in anything you write from its answer. When the user asks where a claim comes from, call `rhizome_citation_display` with its [N].
- Counts and complete lists come from `rhizome_conversation_message`, never from counting `rhizome_search` results.
- Create and manage alerts with the `rhizome_alert_*` tools, not through `rhizome_conversation_message`.
