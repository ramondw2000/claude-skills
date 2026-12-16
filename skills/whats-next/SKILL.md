---
name: whats-next
description: Tell the user where we left off in this project and what to do next, with the right links. Use when the user types /whats-next or asks "what's next", "where were we", "what were we doing" or similar, above all at the start of a session. Read-only. To change what it says, use update-whats-next.
---

# What's next

The answer is stored in one notes file per project. Look for it in this
order and use the first one you find:

1. `.claude/whats-next.md` in the project root,
2. `whats_next.md` in this project's memory folder, the folder with
   `MEMORY.md` that your instructions name.

Read it every time, even if you think you remember it. Never answer from an
older conversation.

## No notes file?

Give a short answer anyway, from the project's own list of open work if it
has one and from recent commits and uncommitted changes. Say that it's a
best guess, and offer to run `setup-whats-next`.

## Steps

1. Read the notes file.
2. Check it against reality, quickly and read-only:
   - git: is there uncommitted work, and did one of the steps already ship
     after the "Updated" date?
   - what "Sources" lists: is there something newer or more urgent in the
     open work list, and did an answer come in that a step waits for? Skip a
     source this session can't reach, and say so if it matters.
3. Answer. When the notes and reality disagree, reality wins: say what
   changed, and offer to run `update-whats-next`.

## The answer

Short, in plain words, in this order:

1. What we're working on, in one or two sentences.
2. The links, exactly as stored. Never one from "Outdated, never hand out".
3. What the user has to do, numbered. This is the part they need most.
4. What Claude does after that.
5. "Don't forget" items, if any.
6. One line on what comes after this.

Leave out empty parts, and don't mention "Sources". Say it in one line when
there are uncommitted changes. End with the one step you'd start with.

Don't start on the work and don't change any files: this skill only answers.
