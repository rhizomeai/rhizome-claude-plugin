# Rhizome AI for Claude

Cited answers to life-science regulatory questions, from the documents regulators publish: FDA, EMA, MHRA, PMDA, Health Canada, Swissmedic, TGA, China NMPA/CDE, MFDS, ICH and more.

Ask Claude about drug, biologic and medical device approvals, 510(k), De Novo and PMA clearances, EPARs, labels, complete response letters, warning letters, Form 483 inspections, recalls, guidance documents, advisory committees or clinical trials. Claude sends the question to Rhizome, which searches the regulators' own documents and returns an answer with page-level citations.

## What's included

- **Rhizome AI connector**: Rhizome's remote MCP server at `https://rhizomeai.com/api/mcp`.
- **`rhizome-regulatory-research` skill**: tells Claude when to use Rhizome (regulatory questions, before web search) and how to call it.
- Biotech skills, each a workflow over the same connector:
  - **`biotech-asset-dossier`**: a cited dossier on a drug, target or competitor asset, as a Word brief with an optional Excel tracker.
  - **`endpoint-and-trial-precedent`**: endpoints, estimands, comparators and other trial design choices regulators accepted or rejected, with an optional check of your draft protocol.
  - **`agency-meeting-and-crl-prep`**: a prep pack for an FDA or EMA meeting, from the issues raised in complete response letters, refusals and advisory committees for comparable products.
  - **`global-biotech-pathway`**: a country-by-country matrix for a multi-regional trial or global registration.
  - **`cmc-and-cdmo-readiness`**: a manufacturing site's FDA compliance record, or what regulators cite for a modality's manufacturing.
  - **`biotech-watchlist-and-briefing`**: sets up Rhizome alerts for a portfolio or competitor set, triages new matches and writes a periodic briefing.
  - **`indication-landscape-initiate`**: approved and clinical-stage assets in one indication, as a Word report with an Excel pipeline tracker.
  - **`505b2-and-biosimilar-pack`**: patents, exclusivities, product-specific guidances, PTAB challenges, excipient limits and bridging precedent for a 505(b)(2) or biosimilar program against a named reference product.

## Setup

1. Install the plugin.
2. When Claude first uses the connector, sign in with your Rhizome account. New accounts get free messages, no credit card needed: [rhizomeai.com/sign-up](https://rhizomeai.com/sign-up).

## Example questions

- "When did FDA first approve a drug for NF1 plexiform neurofibromas, and for what ages?"
- "Which warning letters did FDA send to manufacturing sites in Goa in 2020?"
- "What was the first COVID-19 treatment EMA granted a conditional marketing authorisation?"

## Checking a skill

`scripts/check-skills.sh` checks every skill's name, description length, the Rhizome tools it names, and wording the plugin directories reject. CI runs it on every pull request.

## Privacy

See Rhizome's [privacy policy](https://rhizomeai.com/privacypolicy).

## License

MIT
