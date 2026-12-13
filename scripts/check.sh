#!/bin/sh
# Checks to run before committing, and on every push (.github/workflows/check.yml). Needs python3; runs Claude Code's
# own validator too when `claude` is installed.
set -eu
cd "$(dirname "$0")/.."
fail=0
say() { printf '%s\n' "$*"; }

# Every manifest parses, and the versions match: installs only update when `version` changes, in each of them.
python3 - <<'PY' || fail=1
import json, sys
files = [".claude-plugin/plugin.json", ".claude-plugin/marketplace.json", ".cursor-plugin/plugin.json", "plugin.json", "mcp.json", ".mcp.json", ".agents/plugins/marketplace.json", "claude/hooks.json", "gemini-extension.json"]
data = {}
for f in files:
    try:
        data[f] = json.load(open(f))
    except Exception as e:
        sys.exit(f"{f} doesn't parse: {e}")
versions = {f: data[f]["version"] for f in (".claude-plugin/plugin.json", ".cursor-plugin/plugin.json", "plugin.json", "gemini-extension.json")}
if len(set(versions.values())) != 1:
    sys.exit(f"Versions differ: {versions}")
if data[".claude-plugin/plugin.json"].get("hooks") != "./claude/hooks.json":
    sys.exit(".claude-plugin/plugin.json must point hooks at ./claude/hooks.json")
urls = {data[".mcp.json"]["mcpServers"]["Fullsight"]["url"], data["mcp.json"]["mcpServers"]["fullsight"]["url"], data[".cursor-plugin/plugin.json"]["mcpServers"]["Fullsight"]["url"], data["gemini-extension.json"]["mcpServers"]["fullsight"]["httpUrl"]}
if urls != {"https://fullsight.app/api/mcp"}:
    sys.exit(f"The MCP server addresses differ: {urls}")
# Codex refuses a server entry with any other field ("unknown field"), and then never starts it or offers to sign in.
extra = set(data["mcp.json"]["mcpServers"]["fullsight"]) - {"type", "url", "headers"}
if extra:
    sys.exit(f"mcp.json's server has fields Codex rejects: {sorted(extra)}")
print(f"manifests: ok (version {versions['plugin.json']})")
PY

# Codex, Gemini CLI and others load hooks/hooks.json by default, and OpenAI's directory refuses plugins with hooks.
if [ -e hooks ]; then say "hooks/ exists: move it to claude/ (see claude/session-start.sh)"; fail=1; else say "no hooks/: ok"; fi

# Every skill has frontmatter with a name matching its folder, and a description.
for f in skills/*/SKILL.md; do
  dir=$(basename "$(dirname "$f")")
  name=$(awk 'NR==1 && $0!="---"{exit} NR>1 && $0=="---"{exit} /^name:/{sub(/^name:[ \t]*/,""); print; exit}' "$f")
  grep -q '^description:' "$f" || { say "$f has no description"; fail=1; }
  [ "$name" = "$dir" ] || { say "$f: name '$name' doesn't match its folder '$dir'"; fail=1; }
done
say "skills: checked $(ls skills | wc -l | tr -d ' ')"

# Every skill tells the person how to sign in in each tool the same way, so the wording can't drift apart again.
signin='in Claude Code, run `/mcp` and choose `plugin:fullsight:Fullsight`; in the Claude app, open Fullsight in Customize › Plugins and connect it under Connectors; in Cursor, sign in from Fullsight in Cursor'"'"'s MCP settings; in Gemini CLI, run `/mcp auth fullsight`; in Codex, run `codex mcp login fullsight` or sign in from the plugin'"'"'s settings; in ChatGPT, sign in from the plugin'"'"'s settings.'
for f in skills/*/SKILL.md; do
  grep -qF "$signin" "$f" || { say "$f doesn't have the standard sign-in sentence (see skills/inbox/SKILL.md)"; fail=1; }
done

sh tests/session-start.sh || fail=1

if command -v claude >/dev/null 2>&1; then
  claude plugin validate --strict .claude-plugin/plugin.json >/dev/null 2>&1 && say "claude plugin validate: ok" || { claude plugin validate --strict .claude-plugin/plugin.json; fail=1; }
  claude plugin validate . >/dev/null 2>&1 && say "marketplace: ok" || { claude plugin validate .; fail=1; }
else
  say "claude isn't installed: skipped claude plugin validate"
fi

[ "$fail" = 0 ] && say "All checks passed." || { say "Checks failed."; exit 1; }
