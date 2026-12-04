# Agent skills

Reusable Claude / Cursor skills that are safe to share publicly. No API keys, tokens, or company-only process live here.

This repo is one piece of Blank Software's AI setup pack. The other pieces are the Company OS connector (MCP), company-private skills, and product interop. After you have walked through the pack once or twice for a new seat, everything should be ready to go.

## What belongs here

| Include | Leave out |
| --- | --- |
| Design and craft skills anyone can reuse | Blank Software process skills (`bsl-*`) |
| Public creative tools (VSL, launch video, and similar) | Vectrieve intake, email sweep, CRM / Ledger workflows |
| Skills with `.env.example` only | Real `.env`, keys, OAuth tokens, private URLs |
| Clear `SKILL.md` frontmatter | Client names, unpaid briefs, internal board IDs |

Company-only skills stay in the private `BSLv1` repo under `skills/` (and on each seat's machine under `~/.claude/skills/`). See [Blank Software help: Claude skills](https://blanksoftwarelimited.com/help/claude-skills).

## Skills in this repo

| Skill | Use for |
| --- | --- |
| `avoid-ai-design-tells` | Stop sites and UI from reading as generic AI slop |
| `hormozi-vsl` | Hormozi-style video sales letters |
| `launch-video` | Code-rendered product launch / app ads |

## Install

### Claude Code

```bash
git clone https://github.com/OWNER/agent-skills.git ~/src/agent-skills
mkdir -p ~/.claude/skills
cp -R ~/src/agent-skills/avoid-ai-design-tells ~/.claude/skills/
cp -R ~/src/agent-skills/hormozi-vsl ~/.claude/skills/
cp -R ~/src/agent-skills/launch-video ~/.claude/skills/
```

Replace `OWNER` with the GitHub owner once this repo is published. To refresh later, pull and copy again (or symlink the folders into `~/.claude/skills/`).

### claude.ai and the Claude desktop app

Zip each skill folder, then upload under **Settings > Capabilities > Skills**. An org owner can provision skills for the whole organisation. Menu paths move; check as you go.

### Cursor

Copy or symlink the same folders into `~/.cursor/skills/` (or your team's skills path). Cursor picks up `SKILL.md` the same way. Project rules stay in each product repo; skills are the shared how-to layer.

Optional keys for `launch-video` (Fish, ElevenLabs, and similar) go in your own environment or a local `.env` that is never committed. Start from `launch-video/.env.example`.

## Full AI setup (not only MCP product interop)

Skills are not a replacement for connectors. A seat that builds or runs company work usually needs all of the following.

1. **Seat** in the BSL Company OS ([getting started](https://blanksoftwarelimited.com/help/getting-started)).
2. **Claude connected** to `https://blanksoftwarelimited.com/mcp` ([connect Claude](https://blanksoftwarelimited.com/help/connect-claude)). Same idea applies if you use Cursor with the Company OS MCP: attach the connector, do not paste long-lived tokens into git.
3. **Skills**
   - Public craft skills from this repo (design tells, VSL, launch video, and whatever else we add here).
   - Company skills from `BSLv1/skills/` (email sweep, client site process, design process, system design, client updates).
4. **Email sweep** if they want the morning brief ([email sweep](https://blanksoftwarelimited.com/help/email-sweep)).
5. **Product interop** only when the work crosses products (Company OS ↔ FlatMatch and friends). That contract lives in `BSLv1/docs/interop/mcp-product-interop.md`. It is the MCP product layer, not the whole AI setup.

Claude (claude.ai, desktop, Claude Code) and Cursor are both first-class. The connector and skills work the same idea in each: tools for live company data, skills for repeatable craft and process.

## Publishing rules

- Public by default for skills that are not Blank Software-only.
- Never commit secrets. Scan for `.env`, `*_API_KEY=`, tokens, and private Firebase / Cloud Run URLs before every push.
- Prefer `.env.example` with empty values.
- Keep company process, client specifics, and internal board or CRM detail out of this repo.
- When you create a new skill, decide public vs company in the first commit message or PR description.

## Adding a skill

1. Author it under a folder with `SKILL.md` (name + description in frontmatter).
2. If it is company-only, put it in `BSLv1/skills/` instead.
3. If it is public, add it here, update the table above, and keep the install copy list in the Company OS help article in sync.
