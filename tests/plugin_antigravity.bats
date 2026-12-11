#!/usr/bin/env bats

setup() {
  REPO="$(cd "$BATS_TEST_DIRNAME/.." && pwd)"
  P="$REPO/plugins/antigravity"
}

@test "antigravity plugin passes agy strict validation" {
  command -v agy >/dev/null || skip "agy is not installed"
  run env HOME="$BATS_TEST_TMPDIR" agy plugin validate --strict "$P"
  [ "$status" -eq 0 ]
  [[ "$output" == *"skills 6"* ]]
}

@test "antigravity plugin omits agy delegation" {
  [ ! -e "$P/skills/delegate-agy" ]
  ! grep -rq 'delegate-agy\|sub run agy' "$P/skills"
  grep -q 'Never delegate to the agy harness' "$P/skills/delegate/SKILL.md"
}
