# claude-skills

A collection of Claude Code skills, kept in one place so my projects can use
them. Every folder under [`skills/`](skills/) is one skill. A few are mine;
most were written by other people and copied here. See [Credits](#credits)
for who made what.

## Use them in a project

**As a plugin** (updates come through `/plugin`). In Claude Code:

```
/plugin marketplace add ramondw2000/claude-skills
/plugin install ramon-skills@ramon-skills
```

Plugin skills carry a prefix: `/ramon-skills:cpm`, `/ramon-skills:how`, and
so on. Claude also picks them up on its own when a request matches.
To get new or changed skills later: `/plugin marketplace update ramon-skills`.

**As plain skills** (short names like `/cpm`, copied into the project).
Run inside the project folder:

```powershell
# Windows PowerShell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/ramondw2000/claude-skills/main/install.ps1)))
```

```bash
# macOS / Linux / Git Bash
curl -fsSL https://raw.githubusercontent.com/ramondw2000/claude-skills/main/install.sh | bash
```

Add `-Global` (PowerShell) or `--global` (bash) to install into
`~/.claude/skills`, which makes them available in every project on that
machine. Skills that are already there are skipped unless you add `-Force`
or `--force`. Pick one way per project: the plugin and the copied skills
together would give you each skill twice.

## Add a skill

1. Copy [`templates/SKILL.md`](templates/SKILL.md) to `skills/<name>/SKILL.md`.
   The folder name and the `name:` line must match.
2. Fill in the description and the instructions.
3. Commit and push.

Nothing else needs updating: the plugin and both install scripts pick up
every folder in `skills/` that has a `SKILL.md`.

## What's in here

| Skill | Use it for | Origin |
|---|---|---|
| `blast-radius` | What a change could break outside the diff, proven by running code | Lauren (poteto) |
| `how` | How a part of a codebase works, or where new code should live | Lauren (poteto) |
| `ce-noslop` | Rewriting or checking prose for AI tells while keeping every fact | Every |
| `unslop` | Looser rewrite that cuts AI patterns and adds voice | Lauren (poteto) |
| `humanize-copy` | User-facing copy with zero em-dashes | Mine |
| `bro` | Restating the last answer in plain words | Lauren (poteto) |
| `award-review` | Scoring a website like an Awwwards jury | Mine, drafted with Claude |
| `web-design-guidelines` | Reviewing UI code against Vercel's Web Interface Guidelines | Vercel Labs |
| `frontend-design` | Design direction for new UI | Anthropic |
| `cpm` | Commit, merge into the main branch, push both | Mine |
| `setup-whats-next` | Setting up the "what's next" notes of a project, once | Mine, drafted with Claude |
| `whats-next` | Where we left off and what to do next, from those notes | Mine, drafted with Claude |
| `update-whats-next` | Bringing those notes up to date at the end of a session | Mine, drafted with Claude |

The `skills/` folder is the source of truth; this table is a summary.

## Credits

- **Mine:** `cpm`, `humanize-copy`, `award-review` (I had Claude draft
  this one because no existing skill fit), and `setup-whats-next`,
  `whats-next` and `update-whats-next` (also drafted with Claude).
- **From others, source and license known:** `frontend-design` (Anthropic,
  Apache-2.0), `web-design-guidelines` (Vercel Labs, MIT) and `ce-noslop`
  (Every, MIT). Each keeps its license file in its folder.
- **From Lauren Tan ([poteto](https://github.com/poteto)):**
  - `how` and `unslop` are from the `pstack` plugin in her
    [`plugins` repo](https://github.com/poteto/plugins/tree/main/pstack/skills)
    (MIT, Copyright 2026 Lauren Tan). `unslop` matches it byte for byte
    (apart from a trailing newline); `how` matches except for the default
    model names. Each keeps her license file in its folder.
  - `blast-radius` and `bro` are also hers. I couldn't find them in
    `pstack`, so I don't have their license file; check with her before
    reusing or redistributing them.

## Licenses

The [LICENSE](LICENSE) file (MIT) covers only my own skills and the repo's
scripts. Skills from others stay under their authors' terms: the license file
in each folder where one exists. `blast-radius` and `bro` have no license
information here.
