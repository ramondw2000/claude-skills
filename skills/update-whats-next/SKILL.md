---
name: update-whats-next
description: Bring this project's "what's next" notes up to date, so a new session can pick up where this one stopped. Use when the user types /update-whats-next, asks to save where we are, to note everything for the next session, or to wrap up. Also use it when a step that whats-next lists is finished, or a link in it is replaced.
---

# Update what's next

The `whats-next` skill answers from one notes file per project. Look for it
in this order and use the first one you find:

1. `.claude/whats-next.md` in the project root,
2. `whats_next.md` in this project's memory folder, the folder with
   `MEMORY.md` that your instructions name.

No notes file? Run `setup-whats-next` instead; it writes the first version.

Project details belong in the notes file, never in these skills.

## Steps

1. **Read** the notes file and the detail files it names under "Sources".
2. **Collect what changed** since its "Updated" date:
   - this conversation: what was finished, decided, dropped or handed over,
     and which questions still wait on the user,
   - git: uncommitted work and the commits since that date,
   - the open work list and other places under "Sources".
   Only write down what you saw or checked. Something that is built but not
   reviewed, or written but not committed, is described that way.
3. **Rewrite the notes file** with the same headings, and leave out the empty
   ones: Now, Links, Your turn, Claude's turn, Don't forget, After this,
   "Outdated, never hand out", Sources.
   - Set "Updated" to today's date.
   - Delete finished steps. This file is not a history.
   - Keep it under about 60 lines. Decisions, reasons and how-to details go
     in a detail file.
   - Check every link: it has to be the current version of that page. Move a
     replaced link to "Outdated", and drop outdated links once nobody could
     still confuse them.
   - Keep "Sources", and correct it where it no longer fits. If it's
     missing, add it: where the open work list is and its rules, where
     answers come in, the detail files, what has to stay in step, and quirks
     to be careful with.
   - If the main work changed, say what replaced it and point to the right
     detail file. Create one if the work needs it, next to the notes file.
4. **Bring the rest in line:**
   - the detail file: new decisions with their reasons, and where the source
     files are,
   - every file listed under "Keep in step" and the open work list, each by
     its own rules. Check the size of the diff afterwards: a small edit that
     touches a whole file usually means the line endings changed,
   - the memory index, if you added, renamed or removed a memory file. Keep
     links and steps out of it,
   - files the next session needs that only exist in a temporary folder:
     copy them somewhere that isn't cleared, and note the path.
5. **Report** in a few lines: what changed in the notes, what now comes
   first, and whether anything is uncommitted. Don't commit unless the user
   asks.

Never store passwords, tokens or other secrets. The notes are private: never
add the notes file to a commit, unless the user chose to share it through
git. If it sits in the project and git doesn't ignore it, say so.
