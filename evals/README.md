# Evals

Behavior tests for the skills, run with `claude plugin eval`. Each case sends one prompt to a fresh Claude Code session with only this plugin loaded and grades what it did.

`mocks/Fullsight/` stands in for Fullsight's MCP server, so no run touches a real organization. The answers and `_tools.json` were captured from the hub's demo organization (Northwind). A case's own `mocks/` overrides them: the sign-in cases make every tool answer "not signed in".

Run it (it uses your Claude plan; keep the report local):

```bash
claude plugin eval . --no-publish --trust-plugin --scaffold --allow-tools Write --ablation none --runs 2 --max-cost-usd 10
```

The cases grade outcomes, not whether a skill loaded. In Claude Code the server's own instructions often cover a request, so Claude answers without opening the skill, and that's fine as long as it does the right thing.
