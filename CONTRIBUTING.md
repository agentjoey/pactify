# Contributing & Git Workflow

> The canonical git workflow for the Pactify repo. Decided 2026-06-09.

## Branch model — GitHub flow

- **`main`** is the default branch: always green (full `bats tests/` suite passes), always releasable.
- **All non-trivial work happens on a branch off `main`**, then lands via Pull Request.
- Branch name prefixes:
  | prefix | for |
  |---|---|
  | `feat/` | new features / milestones (e.g. `feat/m1.2-go-cli`) |
  | `fix/` | bug fixes |
  | `docs/` | documentation-only |
  | `chore/` | tooling, deps, housekeeping |
  | `refactor/` | behaviour-preserving restructuring |

## The flow

```bash
git checkout main && git pull
git checkout -b feat/<thing>
# … TDD: write tests, implement, commit often (conventional commits) …
git push -u origin feat/<thing>
gh pr create --base main --title "<title>" --body "<summary + test plan>"
# review (subagent two-stage review, and/or human/community) → then:
gh pr merge <n> --merge --delete-branch     # merge commit preserves the TDD trail
git checkout main && git pull
```

- **Commit messages:** conventional commits — `feat: …`, `fix: …`, `docs: …`, `test: …`, `chore: …`, `refactor: …`.
- **Merge strategy:** default **merge commit** (`--merge`) to preserve the task-by-task TDD history that
  the subagent-driven workflow produces. Use **squash** (`--squash`) only for small, noisy branches.
- **PR body** must include a Summary and a Test Plan (what was run + results).

## Maintainer exception

With `enforce_admins: false` in the branch protection below, the maintainer **may commit trivial
docs/chore changes directly to `main`** (e.g. README/spec touch-ups, status-board updates).
Anything that changes behaviour goes through a PR.

CI (GitHub Actions) runs go vet/test/build + bats + web tests on every push & PR — see
*Branch protection (maintainer)* below for the gate.

## Tests

```bash
bats tests/        # full suite — must be green before any PR merges
```
New behaviour requires focused regression coverage. Run Go checks with an isolated
`PACTIFY_HOME`; see [AGENTS.md](AGENTS.md) for the full development commands.

## Branch protection (maintainer)

`main` requires the CI check to pass and a PR, with admin bypass enabled. To (re)apply
(run after the `test` check has reported on `main` at least once):

```bash
gh api -X PUT repos/agentjoey/pactify/branches/main/protection \
  --input - <<'JSON'
{
  "required_status_checks": { "strict": true, "checks": [ { "context": "test" } ] },
  "enforce_admins": false,
  "required_pull_request_reviews": { "required_approving_review_count": 0 },
  "restrictions": null
}
JSON
```

`enforce_admins: false` lets maintainers direct-push trivial docs/chore commits,
matching the *Maintainer exception* above.

## Plugin distributions

Edit [plugins/src](plugins/src/README.md), then run
`go run ./internal/plugingen/cmd/plugingen` from the repository root. Never hand-edit
generated skills, manifests or CLI checkers. Bump the plugin version in
`plugins/src/config.json` when changing the plugin. Commit source and generated
outputs together; `go run ./internal/plugingen/cmd/plugingen -check` verifies them.
Portable outputs live in `plugins/agent-plugin/` and `plugins/agents-skills/`, and the
Antigravity plugin in `plugins/antigravity/`;
`dist/` remains GoReleaser's disposable output directory. Agents and hooks under
`plugins/pactify/` remain hand-maintained.
