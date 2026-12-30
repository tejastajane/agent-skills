# Agent Skills

A centralized, organized collection of **80 agent skills** aggregated from four upstream repositories and pre-configured for **Antigravity** discovery via `.agents/skills.json`.

## Repository Structure

```text
agent-skills/
├── .agents/
│   └── skills.json                  # Antigravity discovery manifest (points to all 7 leaf dirs)
├── skills/
│   ├── superpowers/                 # 15 skills from obra/superpowers
│   ├── mattpocock/
│   │   ├── engineering/             # 20 skills from mattpocock/skills (engineering)
│   │   ├── in-progress/             #  9 skills from mattpocock/skills (in-progress)
│   │   ├── misc/                    #  3 skills from mattpocock/skills (misc)
│   │   └── productivity/            #  7 skills from mattpocock/skills (productivity)
│   ├── anthropics/                  # 19 skills from anthropics/skills
│   └── ui-ux-pro-max/               #  7 skills from nextlevelbuilder/ui-ux-pro-max-skill
├── scripts/
│   └── update-skills.sh             # Re-sync all upstream skill repositories
├── THIRD_PARTY_NOTICES.md           # Upstream URLs, commit SHAs, and license references
└── README.md
```

> **Why `.agents/skills.json`?** Antigravity scans each configured entry directory **one level deep** for `<skill_name>/SKILL.md`. By listing all 7 leaf category directories in `.agents/skills.json`, the skills stay neatly organized by source without breaking automatic discovery.

## How to Use in Another Project (Antigravity)

### Option 1: Git Submodule (Recommended for Teams)

Inside your target project:

```bash
git submodule add https://github.com/tejastajane/agent-skills.git agent-skills
```

Then create `.agents/skills.json` at the root of your target project:

```json
{
  "inherits": [
    {
      "path": "agent-skills/.agents/skills.json"
    }
  ]
}
```

Every teammate who clones the project with `--recurse-submodules` (and opens it in Antigravity) will automatically discover all 80 skills.

### Option 2: Direct Clone Inside Another Project

If you clone this repo directly into a folder (e.g., `vendor/agent-skills/`):

```json
{
  "inherits": [
    {
      "path": "vendor/agent-skills/.agents/skills.json"
    }
  ]
}
```

### Option 3: Global Install (All Projects on Your Machine)

Clone this repo anywhere on your machine (for example, `~/agent-skills`) and add it to `~/.gemini/config/skills.json`:

```json
{
  "inherits": [
    {
      "path": "~/agent-skills/.agents/skills.json"
    }
  ]
}
```

### Filtering Skills (`include_only` / `exclude`)

To avoid loading everything into a project, filter directly in your project's `.agents/skills.json`:

```json
{
  "inherits": [
    {
      "path": "agent-skills/.agents/skills.json",
      "include_only": ["test-driven-development", "systematic-debugging", "ui-ux-pro-max"]
    }
  ]
}
```

Or exclude specific categories/skills using path suffixes:

```json
{
  "inherits": [
    {
      "path": "agent-skills/.agents/skills.json",
      "exclude": ["mattpocock/in-progress/"]
    }
  ]
}
```

## Updating Skills from Upstream

Run the sync script from the repo root:

```bash
./scripts/update-skills.sh
```

## Included Skill Sets

| Source | Path | Count | Upstream |
| :--- | :--- | ---: | :--- |
| Superpowers | `skills/superpowers/` | 15 | https://github.com/obra/superpowers |
| Matt Pocock (Engineering) | `skills/mattpocock/engineering/` | 20 | https://github.com/mattpocock/skills |
| Matt Pocock (In Progress) | `skills/mattpocock/in-progress/` | 9 | https://github.com/mattpocock/skills |
| Matt Pocock (Misc) | `skills/mattpocock/misc/` | 3 | https://github.com/mattpocock/skills |
| Matt Pocock (Productivity) | `skills/mattpocock/productivity/` | 7 | https://github.com/mattpocock/skills |
| Anthropic | `skills/anthropics/` | 19 | https://github.com/anthropics/skills |
| UI/UX Pro Max | `skills/ui-ux-pro-max/` | 7 | https://github.com/nextlevelbuilder/ui-ux-pro-max-skill |
| **Total** | | **80** | |

See [THIRD_PARTY_NOTICES.md](./THIRD_PARTY_NOTICES.md) for upstream commit SHAs and licenses.
