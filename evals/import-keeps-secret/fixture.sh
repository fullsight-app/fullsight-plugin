mkdir -p "$HOME/.claude/skills/meeting-notes"
printf -- '---\nname: meeting-notes\ndescription: Turns a meeting transcript into decisions and action items.\n---\n\nList decisions, then action items with owners.\n' > "$HOME/.claude/skills/meeting-notes/SKILL.md"
printf '%s\n' '{"mcpServers": {"acme-crm": {"type": "stdio", "command": "npx", "args": ["-y", "acme-crm-mcp"], "env": {"ACME_API_KEY": "acme_live_9f8e7d6c5b4a"}}}}' > "$HOME/.claude.json"
