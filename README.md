# ai-agent-team

A reusable Claude Code setup: a four-role AI agent team plus shared skills for
software development. Generic and infra-free — no credentials, hostnames, or
private paths. Adapt it to any project.

## Agents (`agents/` → `~/.claude/agents/`)

| Agent                   | Role                                            | Edits files? | Model   |
|-------------------------|-------------------------------------------------|--------------|---------|
| `devshift-architect`    | Plan / architecture, lists files to change      | No           | opus    |
| `devshift-implementer`  | Implements the plan, surgical changes           | Yes          | inherit |
| `devshift-reviewer`     | Reviews diffs for bugs + cleanup (default)      | No           | opus    |
| `devshift-debugger`     | Reproduces issues, root-cause, writes tests     | Yes (tests)  | inherit |

Suggested flow: **architect → implementer → reviewer**, with **debugger** for incidents.

## Skills (`skills/` → `~/.config/devshift-ai/skills/`)

- `devshift-core` — think first, simplicity, surgical changes, validation
- `devshift-safety` — secret policy, dangerous-command list, git policy
- `devshift-stack` — backend / frontend / mobile / infra conventions
- `devshift-remote-safety` — read-only SSH diagnostics (keep host mappings local)

## Install

```bash
git clone https://github.com/punnawutbu/ai-agent-team.git
cd ai-agent-team
./restore.sh                # installs agents + skills
./restore.sh --with-claude  # also copies CLAUDE.example.md -> ~/.claude/CLAUDE.md
```

`restore.sh` backs up any existing target file to `*.bak-<timestamp>` before overwriting.

## Notes

- `CLAUDE.example.md` is a template; adapt it and keep private hosts/paths out of git.
- Define any `user@host` SSH mappings in a LOCAL, untracked file — never commit them.
