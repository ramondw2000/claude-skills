# claude-skills

A Claude Code plugin marketplace whose single plugin (`ramon-skills`, served
from the repo root) is every folder under `skills/`.

## Adding or changing a skill

- New skill: `skills/<name>/SKILL.md`, starting from `templates/SKILL.md`.
  The folder name must equal the frontmatter `name:`.
- Skills here must work in any project: no paths, services or tools that
  only exist in one repo. Put project-specific skills in that project's own
  `.claude/skills/` instead.
- Add a row to the table in `README.md`. Nothing else lists skills; don't
  add a skills array to `.claude-plugin/plugin.json`, since the plugin
  discovers `skills/` by itself.
- Skills taken from someone else keep their license file in their folder,
  and get a line in the README's Licenses section.
- Run `claude plugin validate .` before committing.
