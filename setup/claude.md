# Sim404 on Claude

How to load Sim404 in Claude. For how to play (characters, sessions, saving), see the [guide](../GUIDE.md).

## Claude app (web, desktop, mobile)

Works on every plan. You install it once and it's on all your devices.

1. Turn on **Settings → Capabilities → Code execution and file creation** (skills need it).
2. Download `sim404-skill.zip` from the repo's Releases page (or build it yourself with `sh scripts/package-skill.sh`).
3. Go to **Customize → Skills**, click **+** → **Create skill** → **Upload a skill**, and choose the zip.
4. Make sure Sim404 is toggled on. Then ask to play ("let's start a Sim404 session") or type `/init`. Claude loads the skill when your request matches; if it doesn't, say "use the Sim404 skill".

## Claude Code

```
/plugin marketplace add OWNER/sim404
/plugin install sim404@sim404
```

Start it with `/sim404:sim404`, or just ask to play. `/plugin marketplace update sim404` pulls new versions.

The app and Claude Code are installed separately: the uploaded skill doesn't appear in Claude Code, and the plugin doesn't appear in your chats.

## Recommended: one Project per campaign

Skills belong to your account and work inside any Project, so a Project can do the session setup for you.

1. Create a Project named after the campaign.
2. Add as project files: the **GM dossier** and the **latest WSR export**. Only those two. Anything in project files is visible to the GM in every chat, and your character files and session reports hold classified facts and the full record — keep those in your own notes (see [where to keep your files](../GUIDE.md#where-to-keep-your-files)).
3. Paste this into the Project instructions:

   > Every chat in this project is a Sim404 session. Use the Sim404 skill. The GM dossier and the latest WSR export are in the project files: treat them as canon and pick up from the WSR's current world state. Wait for my `/init` before starting.

4. After each `/save`, replace the old WSR in the project files with the new one, and save the Session Report as the next `session-NN.md` in your campaign folder.

Each new chat in the Project then starts already loaded: type `/init` and play.

## Without the skill

Paste `skills/sim404/SKILL.md` into a Project's instructions and add the templates as project files. Uploading the skill is better: it updates in one place and works in every Project.
