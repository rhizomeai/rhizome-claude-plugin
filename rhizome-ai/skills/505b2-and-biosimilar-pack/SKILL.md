---
name: 505b2-and-biosimilar-pack
description: "Plan a 505(b)(2), reformulation or biosimilar program against a named reference product with Rhizome AI: FDA product-specific guidances, Orange Book and Purple Book patents and exclusivities, PTAB inter partes and post-grant review challenges, inactive ingredient limits, and FDA and EMA precedent on bridging, biosimilarity and interchangeability. Looks up the reference product's records directly and writes a cited Word development pack. Use when the user is planning a 505(b)(2), new formulation or route, or biosimilar or interchangeable program, or asks about a reference drug's patents, exclusivities, PSG or an excipient's IID limit. Not for new chemical entity programs."
---

# 505(b)(2) and biosimilar development pack

What a 505(b)(2), reformulation or biosimilar program against a named reference product has to clear, from FDA's and EMA's own records, through Rhizome.

## A. A quick lookup on a named product, patent or excipient

Make one `rhizome_search` call with the user's request in plain words as `query`, and:

- **A reference drug's patents, exclusivities and PSG**: `keywords` `["<ingredient>"]`, `datasets` `["fda_orange_book", "fda_psg_guidance"]`, `filters` `{"fda_orange_book": {"trade_name": "<BRAND NAME>"}, "fda_psg_guidance": {"active_ingredient": "<ingredient>"}}`. Add `"license_type": "patent"` or `"exclusivity"` to the Orange Book filter when the user asks for one of them.
- **A reference biologic and its biosimilars**: `keywords` `["<proper name>"]`, `datasets` `["fda_purple_book"]`, `filters` `{"fda_purple_book": {"proper_name": "<proper name>"}}`.
- **PTAB challenges to a patent**: `keywords` `["<patent number>"]`, `datasets` `["uspto_ptab_decisions"]`, `filters` `{"uspto_ptab_decisions": {"patent_number": "<patent number>"}}`, or `"patent_owner": "<company>"` when the user names the company instead.
- **An excipient's limit in approved products (IID)**: `keywords` `["<excipient>"]`, `datasets` `["fda_inactive_ingredients"]`, `filters` `{"fda_inactive_ingredients": {"ingredient_name": "<excipient>", "route": "<ROUTE>"}}`.

Show what came back with each record's key fields and link. Orange Book rows come one per product, patent and use code, so say these are the matching records found, not a complete list; use `next_offset` for more and `rhizome_document_read` for a document's full text. For a full patent and exclusivity estate, a loss-of-exclusivity date, counts or a comparison, use part B.

## B. The development pack

1. Ask once, in one message, for whatever the user hasn't already said:
   - **Reference product**: the drug or biologic, by brand or ingredient.
   - **Program**: a 505(b)(2) and its change (new formulation, dosage form, route, strength, combination or indication), or a biosimilar, with or without interchangeability.
   - **Markets**: the US, and the EU, UK, Canada and Australia unless the user names others.
   - **Format**: a Word (.docx) development pack, or an answer in chat.
2. Call `rhizome_conversation_message` with the user's request in their words plus that scope, e.g. "Development pack for a 505(b)(2) long-acting injectable of aripiprazole against Abilify Maintena, US and EU, as a Word document." Don't add sub-questions, section lists or sources to check: Rhizome plans the research itself.
3. If Rhizome answers with a clarifying question, ask the user and send the reply with the same `conversation_id`.
4. Call `rhizome_conversation_wait` with the `conversation_id` until the status is `completed`, then show the result with `rhizome_conversation_display`. Don't answer from your own knowledge in the meantime.
5. Say in one line which requested markets the cited sources cover and which they don't. Offer once to watch the reference product; if the user agrees, call `rhizome_alert_create` with a prompt like "New Orange Book patent and exclusivity listings, PSG revisions and PTAB decisions for <product>".

## Coverage

- The FDA, USPTO, EMA, UK, Canadian and Australian sources this uses are available on every account.
- If `rhizome_search` says a dataset isn't included for this user, or Rhizome's answer says a source is outside this account, leave it out and carry on. Don't retry, and don't fill the gap from the web or your own knowledge.

## Rules

- Regulatory facts come from Rhizome. Don't blend in web search results or your own knowledge; if Rhizome found nothing, say so.
- Keep Rhizome's [N] source links and document links in anything you write.
- Counts and complete lists come from `rhizome_conversation_message`, never from counting `rhizome_search` results.
- Create and manage alerts with the `rhizome_alert_*` tools, not through `rhizome_conversation_message`.
