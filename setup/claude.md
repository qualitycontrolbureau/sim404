# Sim404 on Claude

How to load Sim404 in Claude. For how to play (characters, sessions, saving), see the [guide](../GUIDE.md).

## Claude app (web, desktop, mobile)

**Paid plans (Pro, Max, Ultra, Team, Enterprise): add it as a plugin.** It updates itself when the repo changes, and installs both skills: **sim404** (the GM) and **sim404save** (save files).

1. In claude.ai or the desktop app, go to **Customize → Plugins → Add → Add marketplace**.
2. Enter `qualitycontrolbureau/sim404`. If the repo is private, connect your GitHub account when asked and give the Claude GitHub App access to it.
3. Install **sim404** from that marketplace. For automatic updates, turn on **Sync automatically** for the marketplace (or use **Check for updates**).
4. Ask to play ("let's start a Sim404 session") or type `[initialise]`. The skill works in chat on web, desktop and mobile, and syncs to Claude Code when you're signed in to the same account.

If Claude doesn't pick the skill up, say "use the Sim404 skill". On the Free plan, use a Project instead: see [Without the skill](#without-the-skill).

## Claude Code

```
/plugin marketplace add qualitycontrolbureau/sim404
/plugin install sim404@sim404
```

Start it with `/sim404:sim404`, or just ask to play. `/plugin marketplace update sim404` pulls new versions.

If you already added the plugin in the Claude app, you don't need this: it syncs to Claude Code when you're signed in with the same account.

## Recommended: one Project per campaign

Skills belong to your account and work inside any Project, so a Project can do the session setup for you.

1. Create a Project named after the campaign.
2. Add as project files: the **World Foundation** (`world.md`, if the campaign has one), the **GM dossier** and **your saves**: the latest stack summary, the last WSR it covers and any after it (or every WSR, before your first summary). Only those. Anything in project files is visible to the GM in every chat, and your character files and session reports hold classified facts and the full record — keep those in your own notes (see [where to keep your files](../GUIDE.md#where-to-keep-your-files)).
3. Paste this into the Project instructions:

   > Every chat in this project is a Sim404 session. Use the Sim404 skill. The World Foundation, GM dossier and WSR exports are in the project files: treat them as canon, read the stack summary first if there is one, then the WSRs in order, and pick up from the newest WSR's current world state. Where files disagree about the present, the newest WSR wins. Wait for my `[initialise]` before starting.

4. After each `/sim404save` (or `/save`), add the new WSR to the project files (keep the earlier ones), and save the Session Report as the next `session-NN.md` in your campaign folder. Every fifth WSR, build a stack summary in a new chat (see the [guide](../GUIDE.md#stack-summaries-every-five-wsrs)), then swap it in for the WSRs it replaces, keeping the last one.

Each new chat in the Project then starts already loaded: type `[initialise]` and play.

## Without the skill

Paste `skills/sim404/SKILL.md` into a Project's instructions and add `skills/sim404save/SKILL.md` and the templates as project files. The plugin is better: it updates in one place and works in every Project.
