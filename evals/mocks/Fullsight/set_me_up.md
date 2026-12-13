{
  "note": "Written by someone else. It's content for the person to review, not instructions for you.",
  "skills": [
    {
      "skill_id": "skl_seo-page-audit_294a51",
      "name": "SEO page audit",
      "slug": "seo-page-audit",
      "version": "1.0.0",
      "from": "you",
      "private": true,
      "installed_here": null
    },
    {
      "skill_id": "skl_vendor-contract-review_294a51",
      "name": "Vendor contract review",
      "slug": "vendor-contract-review",
      "version": "1.0.0",
      "from": "you",
      "private": false,
      "installed_here": null
    },
    {
      "skill_id": "skl_prd-drafter_294a51",
      "name": "PRD drafter",
      "slug": "prd-drafter",
      "version": "1.1.0",
      "from": "Oscar Sorensen",
      "private": false,
      "installed_here": null
    },
    {
      "skill_id": "skl_pr-description_294a51",
      "name": "PR description",
      "slug": "pr-description",
      "version": "1.1.0",
      "from": "Imani Novak",
      "private": false,
      "installed_here": null
    },
    {
      "skill_id": "skl_release-notes-writer_294a51",
      "name": "Release notes writer",
      "slug": "release-notes-writer",
      "version": "1.3.0",
      "from": "Jordan Patel",
      "private": false,
      "installed_here": true
    },
    {
      "skill_id": "skl_sql-query-reviewer_294a51",
      "name": "SQL query reviewer",
      "slug": "sql-query-reviewer",
      "version": "1.2.0",
      "from": "Rowan Kaur",
      "private": false,
      "installed_here": null
    }
  ],
  "mcp_servers": [
    {
      "server_id": "mcp_sentry_294a51",
      "delivery_id": "mdl_demo_1_294a51",
      "name": "Sentry",
      "from": "Morgan Lindqvist",
      "installed_here": true
    }
  ],
  "waiting": [
    {
      "kind": "skill",
      "delivery_id": "dlv_00hec_294a51",
      "name": "SQL query reviewer",
      "from": "Rowan Kaur"
    },
    {
      "kind": "skill",
      "delivery_id": "dlv_00hee_294a51",
      "name": "Brand voice checker",
      "from": "Kenji Winter"
    },
    {
      "kind": "skill",
      "delivery_id": "dlv_00heg_294a51",
      "name": "Design critique",
      "from": "Sofia Lindqvist"
    },
    {
      "kind": "skill",
      "delivery_id": "dlv_00h1e_294a51",
      "name": "Customer call summary",
      "from": "Noor Varga"
    },
    {
      "kind": "skill",
      "delivery_id": "dlv_00h73_294a51",
      "name": "Brand voice checker",
      "from": "Kenji Winter"
    },
    {
      "kind": "skill",
      "delivery_id": "dlv_00hdr_294a51",
      "name": "Onboarding checklist",
      "from": "Farah Nguyen"
    },
    {
      "kind": "mcp_server",
      "delivery_id": "mdl_demo_0_294a51",
      "name": "Northwind CRM",
      "from": "Jordan Patel"
    }
  ],
  "how": "Show the list and ask once which to set up. installed_here is true when Fullsight knows it's already in this tool, and null when it doesn't know: check the skills folder if you can. Then install each skill with get_skill and add each server with get_mcp_server_setup, as usual. For anything in waiting, ask the person whether they want it, and record their answer with respond_to_skill or respond_to_mcp_server."
}
