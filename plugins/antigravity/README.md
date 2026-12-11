<!-- Generated from plugins/src; do not edit. -->

# Pactify for Antigravity

Generated at `plugins/antigravity/`, this directory is the Antigravity plugin
(version 0.9.0, license FSL-1.1-MIT) for the agy CLI and the Antigravity app.
It requires pactify >= 0.15.0, git, macOS or Linux, and an installed and
logged-in harness CLI. Each skill includes a local prerequisite checker.
Never run installers on the user's behalf.

## Install

### Antigravity

Install the [Antigravity plugin](https://github.com/agentjoey/pactify/tree/main/plugins/antigravity)
from its folder URL:

```sh
agy plugin install https://github.com/agentjoey/pactify/tree/main/plugins/antigravity
```

The agy CLI and the Antigravity app share installed plugins. Use the folder URL above:
installing from the repository root selects the Claude Code plugin instead.

pactify runs harness CLIs outside the workspace and the terminal sandbox hides the CLI,
so the skills run pactify commands outside the sandbox. Run `/permissions` and add the
allow rule `command(pactify sub)` so jobs start without a prompt.
In the agy CLI the rule is stored in `~/.gemini/antigravity-cli/settings.json`:

```json
{ "permissions": { "allow": ["command(pactify sub)"] } }
```

The Antigravity plugin has no agy delegation skill; use Antigravity's own subagents for that.


## Skills

Use `/delegate` for default codex delegation or an explicit @alias, `/delegate-codex`,
`/delegate-kimi`, `/delegate-opencode`, or explicitly invoke experimental `/delegate-dsh`.
Use `/jobs` for read-only status. Delegate only on explicit user request.

This plugin has no agy delegation skill. Antigravity already orchestrates its own
subagents, so the skills refuse routes and aliases that resolve to the agy harness.

Each skill starts the job with `--wait 0s --json`, then runs `pactify sub wait <jobId>`
as a background command; Antigravity resumes the conversation when the job finishes.
Review the complete diff and new files, rerun all acceptance commands, then
apply/discard or resume for rework. See each skill for the complete shared rules.
