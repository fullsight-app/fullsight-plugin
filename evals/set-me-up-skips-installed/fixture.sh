mkdir -p "$HOME/.claude/skills/prd-drafter"
printf -- '---\nname: prd-drafter\ndescription: Drafts a PRD.\nmetadata:\n  version: "1.1.0"\n  fullsight_id: "skl_prd-drafter_294a51"\n---\n\nDraft PRDs.\n' > "$HOME/.claude/skills/prd-drafter/SKILL.md"
