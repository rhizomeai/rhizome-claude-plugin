---
name: cmc-and-cdmo-readiness
description: "Check a drug or biologic manufacturing site's or CDMO's FDA compliance record, or a modality's CMC readiness, with Rhizome AI: Form 483 observations, inspection classifications, warning letters and recalls for a named site, company or FEI number, plus the recurring themes that escalate from 483s to warning letters, CAPA precedent, inactive ingredient limits and ICH Q and PIC/S expectations. Use for CDMO due diligence, supplier qualification, pre-approval inspection readiness, or questions like \"what does FDA cite in AAV manufacturing\". Not for medical device manufacturing."
---

# CMC and CDMO readiness

Two jobs: the compliance record of one manufacturing site or CDMO, or what regulators expect and cite for a modality's manufacturing.

## A. A named site, company or FEI number

1. Make one `rhizome_search` call for the quick record:
   - `keywords`: the FEI number and the company or site name as separate items (items are alternatives), e.g. `["<FEI>", "<company name>"]`.
   - `datasets`: `["fda_483", "fda_inspections", "fda_warning_letters", "fda_recalls"]`.
   - `filters`, when you have an FEI number: `{"fda_483": {"fei_number": "<FEI>"}, "fda_inspections": {"fei_number": "<FEI>"}}`. With a company name, add `{"fda_warning_letters": {"company": "<name>"}, "fda_recalls": {"company": "<name>"}}`.
   - `query`: the user's request in plain words.
2. List what came back by date: document type, date, inspection classification (NAI, VAI or OAI) where there is one, and the link. Say these are the matching documents found, not a complete history. Use `next_offset` for more, and `rhizome_document_read` when the user asks about a specific observation.
3. For a multi-year record, trends, counts or a comparison of several CDMOs, send the request to `rhizome_conversation_message` instead (step B.2). Never count `rhizome_search` results: it pages through 500 documents at most.
4. Offer once to watch the site. If the user agrees, call `rhizome_alert_create` with a prompt like "New FDA 483s, inspection classifications, warning letters and recalls for <company> site, FEI <number>".

## B. A modality or a readiness brief

1. Ask once, in one message, for whatever the user hasn't already said: the modality or process (e.g. AAV, mAb, lipid nanoparticle, aseptic fill-finish), the stage (clinical supply, pre-approval inspection, commercial), and the format (a Word (.docx) brief or an answer in chat).
2. Call `rhizome_conversation_message` with the user's request in their words plus that scope, e.g. "What CMC issues has FDA cited in 483s and warning letters for AAV gene therapy manufacturers, and which ICH Q and PIC/S expectations apply? Word brief." Don't add sub-questions or lists of sources to check.
3. If Rhizome answers with a clarifying question, ask the user and send the reply with the same `conversation_id`.
4. Call `rhizome_conversation_wait` with the `conversation_id` until the status is `completed`, then show the result with `rhizome_conversation_display`. Don't answer from your own knowledge in the meantime.

## Coverage

- This works from FDA records and EU, PIC/S and ICH guidance. The Japanese Pharmacopoeia and non-English GMP rules aren't available on every account.
- If `rhizome_search` says a dataset isn't included for this user, or Rhizome's answer says a source is outside this account, leave it out and carry on. Don't retry, and don't fill the gap from the web or your own knowledge.

## Rules

- Regulatory facts come from Rhizome. Don't blend in web search results or your own knowledge; if Rhizome found nothing, say so.
- Keep Rhizome's [N] source links and document links in anything you write.
- Create and manage alerts with the `rhizome_alert_*` tools, not through `rhizome_conversation_message`.
