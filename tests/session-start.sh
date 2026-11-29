#!/bin/sh
# Runs claude/session-start.sh against made-up skill folders and checks what it reports. No network, no real config:
# HOME and CLAUDE_PROJECT_DIR point at a temporary folder.
set -eu
root=$(cd "$(dirname "$0")/.." && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/home/.claude/skills" "$tmp/project/.claude/skills"

skill() { mkdir -p "$tmp/$1/.claude/skills/$2"; printf '%b' "$3" > "$tmp/$1/.claude/skills/$2/SKILL.md"; }

# Stamped by Fullsight: version and id under metadata.
skill home stamped '---\nname: stamped\ndescription: Does things.\nmetadata:\n  version: "1.4.0"\n  fullsight_id: "skl_abc"\n---\nBody\n'
# Windows line endings.
skill home crlf '---\r\nname: crlf\r\ndescription: Saved on Windows.\r\nmetadata:\r\n  version: 2.0.0\r\n---\r\nBody\r\n'
# A multi-line description that mentions a version, before the real one.
skill home wordy '---\nname: wordy\ndescription: >\n  Explains things.\n  version: c 7 is not this skill version\nmetadata:\n  version: "3.1.0"\n---\nBody\n'
# No version or id at all, in the project.
skill project plain '---\nname: plain\ndescription: Nothing else.\n---\nBody\n'
# An old top-level version, still read when metadata has none.
skill project legacy '---\nname: legacy\nversion: 0.2.0\ndescription: Old style.\n---\nBody\n'
# Not a skill file: no frontmatter.
skill project junk 'Just text\n'

out=$(HOME="$tmp/home" CLAUDE_PROJECT_DIR="$tmp/project" sh "$root/claude/session-start.sh")
line=$(printf '%s\n' "$out" | grep '^Installed skills: ')

fail=0
expect() {
  case "$line" in
    *"$1"*) ;;
    *) echo "missing: $1"; fail=1 ;;
  esac
}
expect "stamped 1.4.0 skl_abc"
expect "crlf 2.0.0 -"
expect "wordy 3.1.0 -"
expect "plain none -"
expect "legacy 0.2.0 -"
case "$line" in *junk*) echo "read a file with no frontmatter"; fail=1 ;; esac

off=$(FULLSIGHT_SESSION_CHECK=off HOME="$tmp/home" sh "$root/claude/session-start.sh")
[ -z "$off" ] || { echo "FULLSIGHT_SESSION_CHECK=off still printed"; fail=1; }

[ "$fail" = 0 ] && echo "session-start: ok" || { echo "$line"; exit 1; }
