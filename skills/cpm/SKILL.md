---
name: cpm
description: "Commit, push and merge in one go: commit the current working-tree changes on the work branch, merge it into the main branch with a --no-ff merge commit, and push both. Use when the user says cpm, \"commit push merge\", or asks for those three steps together."
---

# cpm: commit, push, merge

The user typing `/cpm` (or "commit push merge") is the explicit go-ahead for
all three steps. Don't ask for confirmation first.

## Branches

- **Main branch**: the repo's default branch
  (`git symbolic-ref --short refs/remotes/origin/HEAD`, minus `origin/`;
  fall back to `main`, then `master`).
- **Work branch**: `dev` if it exists, otherwise the current branch.
- If the only branch is the main branch, there is nothing to merge: commit
  and push it, and say so.

## Steps

1. **Look first.** Note the current branch (`git branch --show-current`):
   step 5 returns there. Then `git status --short` and `git diff --stat`.
   Stage only the files that belong to the work just done, never
   `git add -A` blindly. If a file's diff stat is far bigger than the edit
   (line endings flipped between LF and CRLF), fix the endings first.
2. **Commit on the work branch** (`git checkout <work>`; uncommitted
   changes carry over). Use a conventional-style subject (`fix(scope): ...`,
   `feat(...)`, `refactor(...)`, `docs: ...`) and a short body saying why.
3. **Merge into the main branch**: `git checkout <main>`, then
   `git merge --no-ff <work>` with the message `Merge <work>: <short summary>`.
4. **Push both** branches.
5. Switch back to the branch from step 1, so the repo is left where it was
   found. Check that `git status -sb` shows the branch in sync with origin
   before reporting. Report the two commit hashes and that both pushes went
   through, in a couple of lines.

## Rules

- Write commit and merge messages to a temp file and pass them with
  `git commit -F` / `git merge -F`. On PowerShell, `-m` breaks on embedded
  quotes; write the file without a BOM
  (`[IO.File]::WriteAllText($f, $msg, (New-Object Text.UTF8Encoding $false))`).
- End every message with the attribution trailer the session asks for, if any.
- If a push hangs or fails with no error through the gh credential helper,
  push with the token inline instead and never print it:
  `$t = gh auth token; git -c credential.helper= push "https://x-access-token:$t@github.com/<owner>/<repo>.git" <work> <main>; git -c credential.helper= fetch "https://x-access-token:$t@github.com/<owner>/<repo>.git" "+refs/heads/<work>:refs/remotes/origin/<work>" "+refs/heads/<main>:refs/remotes/origin/<main>"; $t = $null`.
  A push to a URL doesn't update `origin/*`, so without the fetch
  `git status` reports the branches as ahead.
- If the merge conflicts or a push is rejected, stop and report. Never force.
