---
name: humanize-copy
description: Write or rewrite any user-facing text in this project (page copy, descriptions, headings, labels, empty states, anything a visitor or user reads) so it reads as human-written, with zero em-dashes. Invoke proactively whenever writing or editing user-facing copy, even without an explicit request to "use the skill" or "sound human".
---

# Writing user-facing copy

## When to invoke this

Proactively, whenever the task is writing or editing text a visitor or
user reads: page copy, descriptions, headings, labels, buttons, empty
states, error messages. Don't wait to be asked for this skill by name.

It does not apply to code comments, commit messages, or anything else that
is never shown to a user. Those keep the repo's normal style.

## The rule

Zero em-dashes (—) in user-facing prose. Not "avoid when possible": zero,
including stylistic asides and connectors. Dash-spliced sentences are the
AI-writing tell being removed.

## Beyond dashes: use ce-noslop

For any new or rewritten copy, also run the `ce-noslop` skill (edit mode for
existing text, author mode when drafting): no hype adjectives, no "not X but
Y", no sentence that could describe any other product. It keeps every fact
and only rewrites sentences that fail. For non-English copy it applies only
its seven tests, so read that version once more yourself.

## How to fix a dash

Replace it with whatever fits the sentence:

- A period, splitting it into two sentences.
- A comma.
- A colon, when a list or explanation follows.
- A plain connecting word: "and", "since", "because", "which".

Read the result back. It should sound like something a person would say out
loud, not a lightly edited dash-splice.

### Example

Before:
> Browser-based tool to crop images, entirely client-side — no accounts, no
> server, no uploads.

After:
> Browser-based tool to crop images, entirely client-side. No accounts, no
> server, no uploads.

## Where the copy lives

Find the real source before editing: i18n/dictionary files, components,
markdown content, or a CMS/database edited through an admin UI. If the
project has several languages, edit every language in the same change so
they stay in sync, then run the project's type check or build if the
dictionaries are typed.

## Verifying no dashes slipped through

Grep the section you touched (e.g. `rg "—" path/to/file`). Dashes elsewhere
in the file, unrelated to your edit, are not your concern. For copy stored
in a database, read the saved value back in the UI instead of grepping.
