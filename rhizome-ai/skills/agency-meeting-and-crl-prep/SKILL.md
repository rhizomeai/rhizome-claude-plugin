---
name: agency-meeting-and-crl-prep
description: "Prepare for an FDA or EMA interaction with Rhizome AI: pre-IND, Type A, B or C, end-of-phase-2 and pre-NDA/BLA meetings, and EMA Scientific Advice. Mines complete response letters, EMA refusals and withdrawals, and negative advisory committee votes for comparable products to find the clinical, statistical, nonclinical and CMC issues regulators raised, the questions the agency is likely to ask, and precedent-backed sponsor positions, as a Word pack. Use when the user is drafting a briefing book or meeting questions, or asks what sank similar applications. Not for looking up one CRL or one meeting."
---

# Agency meeting and CRL prep

A prep pack for a meeting with FDA or EMA, built from where comparable programs ran into trouble: complete response letters, EMA refusals and withdrawals, negative advisory committee votes, and the guidance behind them.

## 1. Scope first

Ask once, in one message, for whatever the user hasn't already said:

- **Meeting**: the agency and type (pre-IND; Type A, B or C; end-of-phase-2; pre-NDA/BLA; EMA Scientific Advice), or an upcoming marketing application.
- **Product**: modality, indication and development stage.
- **Their draft**: whether they have draft meeting questions or a briefing book to check.
- **Format**: a Word (.docx) pack, or an answer in chat.

## 2. The user's draft (only if they want it checked)

1. Call `rhizome_document_upload`. Pass an attached file as `file` if the tool takes files; otherwise pass `filename` and `content` with the draft's text. If the tool can't take the file (a PDF or Word file), ask the user to upload it at rhizomeai.com/docs and find it with `rhizome_document_list`.
2. The upload is saved in the user's Rhizome library, so upload only what the user asked you to share.
3. Pass the returned `document_id` in the `document_ids` of the message below.

## 3. Send it to Rhizome

1. Call `rhizome_conversation_message` with the user's request in their words plus the scope they chose, e.g. "We have a Type B end-of-phase-2 meeting for an oral GLP-1 agonist in obesity. What issues have FDA complete response letters and advisory committees raised for comparable products, and what will FDA likely ask? Word pack." Don't add sub-questions or lists of letters to check: Rhizome plans the research itself.
2. If Rhizome answers with a clarifying question, ask the user and send the reply with the same `conversation_id`.
3. Call `rhizome_conversation_wait` with the `conversation_id` until the status is `completed`. Don't answer from your own knowledge in the meantime.
4. Show the result with `rhizome_conversation_display`. When the user wants to see the letter behind a point, call `rhizome_citation_display` with its [N].

## 4. After the pack

- To go deeper on one failure mode or one anticipated question, send it to `rhizome_conversation_message` with the same `conversation_id`.

## Coverage

- This works from FDA, EMA and ICH documents. If the user asks about another agency, include it in the message; when Rhizome's answer says that agency's documents are outside this account, leave it out and carry on. Don't retry, and don't fill the gap from the web or your own knowledge.

## Rules

- Regulatory facts come from Rhizome. Don't blend in web search results or your own knowledge; if Rhizome found nothing on a point, say so.
- Keep Rhizome's [N] source links in anything you write from its answer.
- Counts and complete lists come from `rhizome_conversation_message`, never from counting `rhizome_search` results.
