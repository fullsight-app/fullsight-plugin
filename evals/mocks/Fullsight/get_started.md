{
  "role": "admin",
  "personal": [
    {
      "step": "Bring in the skills and MCP servers you already use",
      "how": "Ask your AI tool to bring your setup into Fullsight. It lists what it finds and saves only what you pick: skills as your private drafts, MCP servers sent for review.",
      "ai_can_help": true
    },
    {
      "step": "Set up what's yours in this AI tool",
      "how": "7 skills and 1 MCP server to set up, with set_me_up.",
      "ai_can_help": true,
      "done": false
    },
    {
      "step": "Answer what colleagues sent you",
      "how": "7 waiting in your inbox.",
      "ai_can_help": true
    }
  ],
  "organization": [
    {
      "id": "connect",
      "step": "Connect your first AI platform",
      "detail": "Add an admin key for Claude, ChatGPT, Grok Build, Copilot, Gemini or the OpenAI API. Removing seats is opt-in.",
      "done": true,
      "optional": false,
      "problem": null,
      "where": "http://localhost:3000/platforms?connect=1",
      "on_the_site": true
    },
    {
      "id": "sync",
      "step": "See your first sync finish",
      "detail": "Seats, usage and spend appear once it's done. Large accounts can take a while.",
      "done": true,
      "optional": false,
      "problem": null,
      "where": "http://localhost:3000/platforms",
      "on_the_site": true
    },
    {
      "id": "directory",
      "step": "Bring in your company directory",
      "detail": "Sync Entra ID, Google Workspace or Okta, or import a CSV, to spot leavers' seats. Syncing also lets you see which AI apps people sign in to.",
      "done": false,
      "optional": false,
      "problem": null,
      "where": "http://localhost:3000/organization?tab=directory",
      "on_the_site": true
    },
    {
      "id": "prices",
      "step": "Set what each seat costs",
      "detail": "Idle seats and savings show in dollars once seats have a price.",
      "done": true,
      "optional": false,
      "problem": null,
      "where": "http://localhost:3000/organization?tab=pricing",
      "on_the_site": true
    },
    {
      "id": "renewals",
      "step": "Add your contract renewal dates",
      "detail": "Get warned before the last day to cut seats.",
      "done": false,
      "optional": false,
      "problem": null,
      "where": "http://localhost:3000/savings",
      "on_the_site": true
    },
    {
      "id": "invite",
      "step": "Invite a teammate",
      "detail": "Share admin work or approvals. Done once they join.",
      "done": false,
      "optional": false,
      "problem": null,
      "where": "http://localhost:3000/organization?tab=members",
      "on_the_site": true
    },
    {
      "id": "sso",
      "step": "Turn on single sign-on",
      "detail": "Let people sign in to Fullsight through Okta, Entra ID or Google Workspace. Done once your domain is verified.",
      "done": false,
      "optional": true,
      "problem": null,
      "where": "http://localhost:3000/organization?tab=authentication",
      "on_the_site": true
    },
    {
      "id": "agents",
      "step": "Collect coding-agent usage",
      "detail": "See Claude Code, Codex and Gemini CLI use from laptops. Prompts and code are never stored.",
      "done": true,
      "optional": true,
      "problem": null,
      "where": "http://localhost:3000/platforms/coding-agents",
      "ai_can_help": "For this laptop, get_coding_agent_setup gives the settings. You create the key on the site and paste it in; it never goes through the AI."
    },
    {
      "id": "plugin",
      "step": "Give your team the Fullsight plugin",
      "detail": "It brings shared skills and MCP servers into people's AI tools. Done once someone connects it.",
      "done": false,
      "optional": true,
      "problem": null,
      "where": "http://localhost:3000/ai-tools",
      "on_the_site": true
    },
    {
      "id": "slack",
      "step": "Get alerts in Slack",
      "detail": "Send the alerts admins get by email to a channel too.",
      "done": false,
      "optional": true,
      "problem": null,
      "where": "http://localhost:3000/organization?tab=notifications",
      "on_the_site": true
    },
    {
      "id": "skill",
      "step": "Add a skill your team uses",
      "detail": "Upload a skill so colleagues can find, install and get updates to it.",
      "done": true,
      "optional": true,
      "problem": null,
      "where": "http://localhost:3000/skills",
      "ai_can_help": "Bring in the skills you already use: they're saved as your private drafts, and sharing one with the team is done on the site."
    }
  ],
  "how": "Show the steps that aren't done, required ones first, in a short list. Offer to do the ones you can help with; for the rest, give the link. Connecting AI platforms, the company directory, single sign-on and Slack need keys or sign-ins that belong on the site, never in this conversation."
}
