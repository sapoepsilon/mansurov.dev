# CLAUDE.md

SvelteKit portfolio site (Svelte 4, Tailwind + shadcn-svelte, Cloudflare Workers). Commands are in `package.json`.

## Workflow
1. Implement what the user asked. Prefer Tailwind classes over custom CSS.
2. Verify it in the running dev server with Playwright MCP.
3. Ask the user to confirm it looks right; commit only after they say yes.
4. Add or update Playwright e2e tests in `tests/` so it can't silently break, then run `npm run test:e2e` again.
5. When green, tell the user it's done or move to the next step of the plan document if there is one.

Commit messages: conventional commits, no mention of Claude Code or Anthropic. Enforced by `scripts/check-commit-msg.sh` (git hook via `npm install`, and CI on PRs).
