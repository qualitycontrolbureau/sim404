# Sim404 on Claude

How to load Sim404 in Claude. For how to play (characters, sessions, saving), see the [guide](../GUIDE.md).

## Claude app (web, desktop, mobile)

**Paid plans (Pro, Max, Ultra, Team, Enterprise): add it as a plugin.** It updates itself when the repo changes.

1. In claude.ai or the desktop app, go to **Customize → Plugins → Add → Add marketplace**.
2. Enter `qualitycontrolbureau/sim404`. If the repo is private, connect your GitHub account when asked and give the Claude GitHub App access to it.
3. Install **sim404** from that marketplace. For automatic updates, turn on **Sync automatically** for the marketplace (or use **Check for updates**).
4. Ask to play ("let's start a Sim404 session") or type `/init`. The skill works in chat on web, desktop and mobile, and syncs to Claude Code when you're signed in to the same account.

**Free plan: upload the skill.**

1. Turn on **Settings → Capabilities → Code execution and file creation** (skills need it).
2. Download `sim404-skill.zip` from the repo's Releases page (or build it with `sh scripts/package-skill.sh`).
3. Go to **Customize → Skills**, click **+** → **Create skill** → **Upload a skill**, and choose the zip.
4. To update, delete the skill and upload the new zip.

Use one route or the other, not both, or you'll have two Sim404 skills. If Claude doesn't pick the skill up, say "use the Sim404 skill".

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
2. Add as project files: the **World Foundation** (`world.md`, if the campaign has one), the **GM dossier** and **every WSR export** (`wsr-01.md`, `wsr-02.md`, ...). Only those. Anything in project files is visible to the GM in every chat, and your character files and session reports hold classified facts and the full record — keep those in your own notes (see [where to keep your files](../GUIDE.md#where-to-keep-your-files)).
3. Paste this into the Project instructions:

   > Every chat in this project is a Sim404 session. Use the Sim404 skill. The World Foundation, GM dossier and WSR exports are in the project files: treat them as canon, read the WSRs in order and pick up from the newest WSR's current world state. Where files disagree about the present, the newest WSR wins. Wait for my `/init` before starting.

4. After each `/save`, add the new WSR to the project files (keep the earlier ones), and save the Session Report as the next `session-NN.md` in your campaign folder.

Each new chat in the Project then starts already loaded: type `/init` and play.

## Without the skill

Paste `skills/sim404/SKILL.md` into a Project's instructions and add the templates as project files. Uploading the skill is better: it updates in one place and works in every Project.
