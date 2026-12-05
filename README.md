# claude-skills

My Claude Code skills, kept in one place so any project can use them.
Every folder under [`skills/`](skills/) is one skill.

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

| Skill | Use it for |
|---|---|
| `blast-radius` | What a change could break outside the diff, proven by running code |
| `how` | How a part of a codebase works, or where new code should live |
| `ce-noslop` | Rewriting or checking prose for AI tells while keeping every fact |
| `unslop` | Looser rewrite that cuts AI patterns and adds voice |
| `humanize-copy` | User-facing copy with zero em-dashes |
| `bro` | Restating the last answer in plain words |
| `award-review` | Scoring a website like an Awwwards jury |
| `web-design-guidelines` | Reviewing UI code against Vercel's Web Interface Guidelines |
| `frontend-design` | Design direction for new UI |
| `cpm` | Commit, merge into the main branch, push both |

The `skills/` folder is the source of truth; this table is a summary.

## Licenses

My own skills are MIT ([LICENSE](LICENSE)). Three come from elsewhere and
keep their own license file in their folder: `frontend-design` (Anthropic,
Apache-2.0), `web-design-guidelines` (Vercel Labs, MIT) and `ce-noslop` (MIT).
