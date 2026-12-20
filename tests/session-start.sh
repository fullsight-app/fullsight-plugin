#!/bin/sh
# Runs claude/session-start.sh against made-up skill folders and checks what it reports. No network, no real config:
# HOME, CLAUDE_PROJECT_DIR and CLAUDE_PLUGIN_DATA point at a temporary folder.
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

run() { HOME="$tmp/home" CLAUDE_PROJECT_DIR="$tmp/project" CLAUDE_PLUGIN_DATA="${1-$tmp/data}" sh "$root/claude/session-start.sh"; }
stamp="$tmp/data/last-session-check"

out=$(run)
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

# Once a day: quiet straight after the first check, and again a day later.
[ -z "$(run)" ] || { echo "printed twice in a day"; fail=1; }
echo $(($(date +%s) - 86000)) > "$stamp"
[ -z "$(run)" ] || { echo "printed again before a day had passed"; fail=1; }
echo $(($(date +%s) - 86401)) > "$stamp"
[ -n "$(run)" ] || { echo "didn't print after a day"; fail=1; }
[ -z "$(run)" ] || { echo "didn't save the new time"; fail=1; }
# A broken time, or one in the future, checks again rather than never.
echo "not a time" > "$stamp"
[ -n "$(run)" ] || { echo "a broken time stopped the check"; fail=1; }
echo $(($(date +%s) + 999999)) > "$stamp"
[ -n "$(run)" ] || { echo "a future time stopped the check"; fail=1; }
# Nowhere to keep the time: stay quiet, without an error.
[ -z "$(run "" 2>&1)" ] || { echo "printed with no data folder"; fail=1; }
[ -z "$(run "$tmp/home/.claude/skills/crlf/SKILL.md/x" 2>&1)" ] || { echo "printed when the time couldn't be saved"; fail=1; }

rm -f "$stamp"
off=$(FULLSIGHT_SESSION_CHECK=off run)
[ -z "$off" ] || { echo "FULLSIGHT_SESSION_CHECK=off still printed"; fail=1; }
[ ! -e "$stamp" ] || { echo "FULLSIGHT_SESSION_CHECK=off still saved a time"; fail=1; }

[ "$fail" = 0 ] && echo "session-start: ok" || { echo "$line"; exit 1; }
