---
name: biotech-watchlist-and-briefing
description: "Run a biotech regulatory watchlist on Rhizome AI alerts: set up scoped alerts for several assets, competitors, indications, targets or manufacturing sites; triage new alert matches with why each one matters and mark them relevant, filtered or read; and write a weekly or monthly executive briefing from the matches. Works in scheduled tasks. Use when the user asks to monitor or track regulatory news across a portfolio or competitor set, to go through their Rhizome alerts, or for a regulatory briefing from them. Not for one-off research questions."
---

# Biotech watchlist and briefing

Three modes on the user's Rhizome alerts. Pick the mode from the request; if it's unclear, ask which one.

## Mode 1: set up a watchlist

1. Call `rhizome_alert_list` to see the alerts the user already has, so you don't create duplicates.
2. Ask once, in one message, for whatever the user hasn't already said:
   - **Subjects**: the assets, competitors, indications, targets or sites to watch.
   - **Document kinds**: e.g. approvals, label changes, complete response letters, guidance, trial registrations, inspections and warning letters, SEC filings.
   - **Markets**: the US, EU, UK, Canada and Australia unless the user names others.
   - **Digest cadence**: daily (the default) or weekly.
3. Create one alert per subject with `rhizome_alert_create`. The `prompt` names one concrete subject and the document kinds, e.g. "New FDA and EMA approvals, label changes and complete response letters for tirzepatide". Give each a short `name`, and set `frequency_hours` to 168 for a weekly digest.
4. Report what each alert watches, from the datasets and keywords the tool echoes back. Matching runs nightly; the user can edit an alert's filters on rhizomeai.com.

## Mode 2: triage new matches

1. Call `rhizome_alert_list` for the alerts and their unread counts.
2. For each alert with unread matches, or the one the user names, call `rhizome_alert_event_list` with `unread_only: true`. Call it again with `state: "to_triage"` for the matches Rhizome's relevance filter was unsure about.
3. Show each match with its title, date, link and Rhizome's "why it matters" note, grouped by alert. Don't re-judge a match from your own knowledge; if a note looks wrong, say so and offer to send a thumbs-down.
4. Apply the user's calls with `rhizome_alert_event_update`: `state` relevant or filtered, `read: true`, and `feedback` up or down with a `comment` on a down. Ask before marking a whole alert read.

## Mode 3: executive briefing

1. The period is the last 7 days for a weekly briefing and the last 30 for a monthly one, unless the user says otherwise.
2. Call `rhizome_alert_list`, then `rhizome_alert_event_list` for each alert. Matches come newest first; keep those dated inside the period.
3. Write the briefing from the matches only: the material items first (approvals, complete response letters, safety actions, warning letters at watched sites), one line each with why it matters and its link, then the rest by alert.
4. Offer a deep dive on a material item. If the user wants one, send their question about it to `rhizome_conversation_message`, wait with `rhizome_conversation_wait` until the status is `completed`, and show it with `rhizome_conversation_display`.

## Scheduled runs

When the request comes from a scheduled task with no one to answer, don't ask questions. Triage lists unread matches without changing their state; a briefing uses the default period. Don't create, change or delete alerts in a scheduled run.

## Rules

- Alerts cover the documents the user's account can reach; there is nothing to check first.
- List, create, update and triage alerts with the `rhizome_alert_*` tools, not through `rhizome_conversation_message`. Use `rhizome_conversation_message` only for a deep dive on a match.
- Regulatory facts come from Rhizome. Don't blend in web search results or your own knowledge.
- Keep every match's link, and Rhizome's [N] source links in anything you write from a deep dive.
