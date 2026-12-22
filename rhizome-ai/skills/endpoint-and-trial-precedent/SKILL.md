---
name: endpoint-and-trial-precedent
description: "Find what FDA, EMA and other regulators accepted or rejected in clinical trial designs, with Rhizome AI: primary and surrogate endpoints, estimands, comparators, single-arm versus randomized designs, external controls, dose optimization, biomarkers and patient-reported outcomes in an indication, from review documents, complete response letters, advisory committees, EPARs, guidance and trial registries. Delivers an Excel precedent matrix and a Word strategy memo, and can stress-test the user's draft protocol or synopsis against that precedent. Use when the user asks which endpoints or trial designs regulators accepted, rejected or pushed back on, or wants precedent for a design decision, e.g. \"has EMA accepted the 6-minute walk test as a primary endpoint in Duchenne?\" Not for finding trials to join, and not for literature reviews."
---

# Endpoint and trial design precedent

What regulators accepted and rejected in trial designs like the user's, from their own reviews, letters, committee records and registries, through Rhizome.

## 1. Scope first

Ask once, in one message, for whatever the user hasn't already said:

- **Indication and setting**: the disease, line of therapy or population, and the modality.
- **Design question**: the primary endpoint, a surrogate endpoint, the estimand, the comparator, dose selection, a biomarker, a patient-reported outcome, or the whole design.
- **Markets**: the US, EU, UK, Canada and Australia unless the user names others.
- **Format**: an Excel (.xlsx) precedent matrix with a Word (.docx) strategy memo, or an answer in chat.

If the user has a draft protocol or synopsis, offer to check it against the precedent.

## 2. The user's draft (only if they want it checked)

1. Call `rhizome_document_upload`. Pass an attached file as `file` if the tool takes files; otherwise pass `filename` and `content` with the draft's text. If the tool can't take the file (a PDF or Word file), ask the user to upload it at rhizomeai.com/docs and find it with `rhizome_document_list`.
2. The upload is saved in the user's Rhizome library, so upload only what the user asked you to share.
3. Pass the returned `document_id` in the `document_ids` of the message below.

## 3. Send it to Rhizome

1. Call `rhizome_conversation_message` with the user's request in their words plus the scope they chose, e.g. "Which primary endpoints have FDA and EMA accepted and rejected for accelerated approval in relapsed or refractory multiple myeloma? Precedent matrix in Excel and a strategy memo in Word." With a draft: "Stress-test my attached synopsis against FDA and EMA precedent for ..." Don't add sub-questions, column lists or sources to check: Rhizome plans the research itself.
2. If Rhizome answers with a clarifying question, ask the user and send the reply with the same `conversation_id`.
3. Call `rhizome_conversation_wait` with the `conversation_id` until the status is `completed`. Don't answer from your own knowledge in the meantime.
4. Show the result with `rhizome_conversation_display`. When the user wants to check a precedent, call `rhizome_citation_display` with the [N] numbers next to it.

## 4. After the answer

- Say in one line which requested markets the cited sources cover and which they don't.
- Follow-ups on the same design (another endpoint, a different comparator) go to `rhizome_conversation_message` with the same `conversation_id`.

## Markets

- Some regulators' documents (Japan's PMDA reviews and jRCT, China's NMPA reviews and ChiCTR, South Korea's MFDS reviews, Health Canada clinical study reports) aren't available on every account. When Rhizome's answer says a requested market is outside this account, leave it out and carry on. Don't retry, and don't fill the gap from the web or your own knowledge.

## Rules

- Regulatory facts come from Rhizome. Don't blend in web search results or your own knowledge; if Rhizome found nothing on a point, say so.
- Keep Rhizome's [N] source links in anything you write from its answer.
- Counts and complete lists come from `rhizome_conversation_message`, never from counting `rhizome_search` results.
