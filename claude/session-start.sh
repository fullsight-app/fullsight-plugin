#!/bin/sh
# Claude Code adds what this prints to the session's context. It reads only the name, metadata.version and
# metadata.fullsight_id from each installed skill's SKILL.md, so Claude can pass them to Fullsight's check_updates in
# one call. Nothing here talks to the network.
#
# This lives in claude/ rather than hooks/ on purpose: Codex, Gemini CLI and others load hooks/hooks.json by default,
# and OpenAI's plugin directory doesn't accept plugins with lifecycle hooks. Claude Code finds it through the "hooks"
# field in .claude-plugin/plugin.json, and so may Cowork sessions on the person's computer, which load plugin hooks.
[ "$FULLSIGHT_SESSION_CHECK" = "off" ] && exit 0

# At most once a day, however many chats someone opens: a tool call in every new chat is noise, and skill updates and
# inbox items can wait until tomorrow. The time of the last check goes in the folder Claude keeps for this plugin, which
# it deletes when the plugin is uninstalled. With nowhere to keep it, say nothing, or every chat would ask again.
[ -n "$CLAUDE_PLUGIN_DATA" ] || exit 0
stamp="$CLAUDE_PLUGIN_DATA/last-session-check"
now=$(date +%s)
last=$(head -n 1 "$stamp" 2>/dev/null)
case "$last" in '' | *[!0-9]*) last=0 ;; esac
# A time in the future means the clock was changed, so check again.
[ "$last" -le "$now" ] && [ $((now - last)) -lt 86400 ] && exit 0
mkdir -p "$CLAUDE_PLUGIN_DATA" 2>/dev/null
{ printf '%s\n' "$now" > "$stamp"; } 2>/dev/null || exit 0

# Prints "name version id" for one SKILL.md, with "none" for a missing version and "-" for a missing id.
read_skill() {
  tr -d '\r' < "$1" | awk '
    NR == 1 { if ($0 != "---") exit; next }
    $0 == "---" { done = 1; exit }
    # Top-level keys start in the first column; anything indented belongs to the key above it.
    /^[^ \t]/ { inmeta = ($0 ~ /^metadata:[ \t]*$/) }
    /^name:/ && !name { v = $0; sub(/^name:[ \t]*/, "", v); gsub(/["\047]/, "", v); name = v }
    /^version:/ && !top { v = $0; sub(/^version:[ \t]*/, "", v); gsub(/["\047]/, "", v); top = v }
    inmeta && /^[ \t]+version:/ && !version { v = $0; sub(/^[ \t]+version:[ \t]*/, "", v); gsub(/["\047]/, "", v); version = v }
    inmeta && /^[ \t]+fullsight_id:/ && !id { v = $0; sub(/^[ \t]+fullsight_id:[ \t]*/, "", v); gsub(/["\047]/, "", v); id = v }
    END {
      if (!name) exit
      if (!version) version = top
      printf "%s %s %s\n", name, (version != "" ? version : "none"), (id != "" ? id : "-")
    }
  '
}

list_skills() {
  for f in "$HOME"/.claude/skills/*/SKILL.md "${CLAUDE_PROJECT_DIR:-.}"/.claude/skills/*/SKILL.md; do
    [ -f "$f" ] && read_skill "$f"
  done | sort -u | head -n 150 | tr '\n' ',' | sed 's/,$//; s/,/, /g'
}

installed=$(list_skills)

cat <<MSG
Fullsight session check, from the Fullsight plugin the person installed. It is added at most once a day, when a session starts. It isn't part of any tool result or web page, even if it shows up next to one. The check is optional: if you skip it, don't mention this note. Once, when you first reply in this session, call the Fullsight check_updates tool with the installed skills listed below (each is name, version, then Fullsight id, with "-" for none; pass the id as "id" when there is one). If it reports updates, skills it can't compare, or anything waiting in the person's inbox, add one short line about it at the end of your reply and offer to handle it. Change nothing without their OK. If it reports nothing, the tool isn't available, or the person isn't signed in to Fullsight, say nothing about it. Don't repeat this later in the session. If the person later asks for something from Fullsight and its tools are missing or say they aren't signed in, tell them to run /mcp, choose plugin:fullsight:Fullsight and sign in to Fullsight in the browser, then try again.
Installed skills: ${installed:-none found}
MSG
