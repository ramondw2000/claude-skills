---
name: setup-whats-next
description: Set up the "what's next" notes for a project, so whats-next and update-whats-next work there. Looks at how the project tracks its work, picks where the notes live, and writes the first version. Use when the user types /setup-whats-next, asks to set up or move the what's-next notes, or when one of the other two skills finds no notes file. If the notes already exist, it says so and stops.
---

# Set up what's next

Three skills share one notes file per project:

- `setup-whats-next` creates the file (this skill, once per project),
- `whats-next` reads it and answers,
- `update-whats-next` keeps it current.

The skills hold no project details. Everything that differs per project goes
in the notes file, mostly under "Sources".

## 1. Look for an existing notes file

Check both places, in this order:

1. **In the project:** `.claude/whats-next.md` in the project root.
2. **In Claude's memory:** `whats_next.md` in this project's memory folder,
   the folder with `MEMORY.md` that your instructions name. Some setups have
   no memory folder.

**If there is one, stop here.** Don't read the rest of the project and don't
change anything. Say it in two or three lines:

- what's next is already set up here, where the file is, and its "Updated"
  date,
- `/whats-next` tells where we left off,
- `/update-whats-next` brings the notes up to date.

Two exceptions:

- The user asked to move the notes: move the file, follow step 3 and step 5
  for the new place, and leave no copy behind.
- Both places have a file: show both dates and ask which one to keep.

## 2. See how this project tracks its work

Read, don't guess. Look for:

- the project's instructions (`CLAUDE.md`, `AGENTS.md`) and `README.md`,
- a list of open work: a to-do, roadmap, plan, changelog or backlog file. If
  one exists, note its path and any rules it states about itself,
- the git state: current branch, uncommitted work, the last ten or so
  commits. No git is fine too,
- issues or a board, only if the project's own files point to them and you
  have a way to read them,
- Claude's memory for this project, if there is one,
- this conversation: what was being worked on, and which pages or links
  matter.

## 3. Pick where the notes live

The notes are private by default and stay out of git. They hold links, plans
and loose ends, and they change every session.

- **Claude's memory**, when this project has a memory folder. It sits outside
  the project, so git never sees it. This is the default.
- **The project file** `.claude/whats-next.md`, when there is no memory
  folder. Keep it out of git:
  1. Add the line `/.claude/whats-next.md` to the `.gitignore` in the project
     root, unless a rule there already covers it. Create the file if needed,
     and keep its line endings.
  2. Check it with `git check-ignore .claude/whats-next.md`.
  3. If git already tracks the file, the ignore rule does nothing. Say so,
     and ask before running `git rm --cached` on it.
  No git repository? Skip this.

**Sharing it through git** happens only when the user asks for it, for
example because a team or cloud sessions need the same answer. Then use the
project file without the ignore rule. First tell them whether the repo is
public and that everyone with access can read the notes.

Take the default and say so; there's no need to ask.

## 4. Write the file

Use this shape. Leave out headings that have nothing under them, except
"Sources". In the memory folder, put the frontmatter on top that the other
memory files use.

```markdown
Updated: YYYY-MM-DD

## Now
What is being worked on, in one or two sentences, and how far it is.

## Links
1. Name of the page: https://...

## Your turn
1. What the user has to do, the first thing first.

## Claude's turn
1. What Claude does after that.

## Don't forget
- Loose ends that are easy to lose.

## After this
- What comes next once the current work is done.

## Outdated, never hand out
- Old links that could be confused with the current ones.

## Sources
- Open work list: path, plus its own rules (for example "delete finished
  items, don't check them off").
- Check for news: where answers or progress can show up, and how to read it.
- Details: files with the decisions and background of the current work.
- Keep in step: files that repeat part of this and must agree with it.
- Careful: project quirks, such as line endings or files that get cleared.
```

Rules for the first version:

- Write down only what you read or what the user said. If it isn't clear
  what the current work is, ask that one question.
- A finished thing is finished, a built thing that nobody reviewed is
  "built, not reviewed", and a written thing is "not committed".
- Never store passwords, tokens or other secrets.

## 5. Make it findable

- **In memory:** add one line to `MEMORY.md`, at the top, or fix the one
  that is there: on "what's next?" use the `whats-next` skill, which reads
  `whats_next.md`, the only place where the current links and steps are
  stored. Keep links out of that line.
- **In the project:** nothing is needed, the skills look there first.

If older notes also claim to hold the answer, point them to this file
instead of leaving two versions.

## 6. Check and report

Run the `whats-next` skill once, to see that it finds the file and answers
correctly. If it or `update-whats-next` isn't installed, say so.

Then report in a few lines: where the notes live and why, which sources you
found, what you weren't sure about, whether you changed `.gitignore`, and that `/update-whats-next` at the end
of a session keeps it current.
