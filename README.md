# Rhizome AI for Claude

Rhizome is an AI regulatory coworker built for biotech and pharma teams planning regulatory strategy. Know what your regulator thinks before you commit to a clinical, CMC, or filing plan, with every claim linked to the exact page and passage in the primary agency record.

Regulatory decisions on a drug or biologic program turn on precedent that rarely lives in web summaries or press releases: what endpoints FDA reviewers accepted or rejected in a multidisciplinary review, what clinical or CMC deficiencies triggered a Complete Response Letter, how an Advisory Committee reacted to a surrogate endpoint, or where EMA and FDA diverged in an EPAR. General web search weighs blogs and trade press alongside agency filings, and leaves your team hunting through 500-page PDFs to check a single claim.

Rhizome researches directly across 155 health-authority databases in 21 countries and 7 international organizations (122.8 million indexed pages as of Nov 2026), including FDA NDA/BLA approval packages, Complete Response Letters, Advisory Committee transcripts, FDA and ICH guidance, prescribing labels, Orange/Purple Book, Form 483s, warning letters, ClinicalTrials.gov, EU CTIS, EMA EPARs, MHRA, Health Canada, TGA, Swissmedic, PubMed, and USPTO patents, plus PMDA and NMPA on Enterprise accounts.

What biotech and pharma teams use Rhizome for in Claude:

- Endpoint & trial design precedent: benchmark accepted vs. rejected primary endpoints, surrogates, comparators, biomarkers, dose optimization, and confirmatory trial commitments across FDA reviews, EPARs, and clinical registries.
- Pre-IND, Type B & EMA Scientific Advice prep: mine CRLs, EMA refusals, and AdComm transcripts for recurring clinical, biostatistics, nonclinical, and CMC objections before an agency meeting.
- Global registration & expedited pathways: compare Breakthrough, Fast Track, Accelerated Approval, Priority Review, Orphan, PRIME, and multi-region submission requirements across US, EU, UK, Canada, Australia, Japan, and China.
- 505(b)(2), biosimilar & competitive intelligence: trace RLD/reference biologic precedents, PSGs, patent/exclusivity timelines, and active Phase 1-3 landscapes.
- CMC & CDMO readiness: audit facility inspection histories, Form 483 observations, warning letters, recalls, and inactive-ingredient limits.
- Your own documents, grounded against agency records: upload a draft protocol, briefing book, or synopsis and cross-check it against primary regulatory precedent.

How it works:

- Deep, multi-round research: Rhizome plans database searches, reads hundreds of primary pages, and synthesizes a cited brief, table, Excel workbook, Word memo, or slide deck.
- Passage-level traceability: open any inline citation directly inside Claude to inspect the highlighted passage on the original regulator page.
- Direct document lookup: fetch and read specific agency records by keyword or document ID when you already know the filing you need.

## What's included

- **Rhizome AI connector**: Rhizome's remote MCP server at `https://rhizomeai.com/api/mcp`.
- Biotech skills, each a workflow over the connector:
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

CI (`.github/workflows/check-skills.yml`) checks every skill's name, description length, the Rhizome tools it names, and wording the plugin directories reject, on every pull request.

## Privacy

The plugin sends your questions, and any files you attach, to Rhizome's MCP server at `https://rhizomeai.com/api/mcp`, which keeps them in your Rhizome account. See Rhizome's [privacy policy](https://rhizomeai.com/privacypolicy).

## License

MIT
