# Sim404 on Gemini

How to load Sim404 in the Gemini app. For how to play (characters, sessions, saving), see the [guide](../GUIDE.md).

Gemini skills use the same `SKILL.md` format as Sim404, so both skills work there as they are: **sim404** (the GM) and **sim404save** (save files).

## Who can use it

Skills work in the Gemini web app (gemini.google.com), the Gemini app on Mac and the Gemini mobile app, for personal Google Accounts aged 18 or over. Work and school accounts are due to get them later. Check [Google's skills help page](https://support.google.com/gemini/answer/17094296) for the current plan and region requirements.

## Install both skills

Each skill is a single file. You need two:

- [`skills/sim404/SKILL.md`](../skills/sim404/SKILL.md): the GM
- [`skills/sim404save/SKILL.md`](../skills/sim404save/SKILL.md): saves (both templates are built in)

You don't need the rest of the repo. The character and dossier templates in `skills/sim404/templates/` are for you to fill in, not for the GM.

**Web or Mac: upload the files**

1. Open each file on GitHub and click **Download raw file**. Keep the filename `SKILL.md`; rename them only if your computer won't hold two files with the same name in one folder.
2. In the Gemini web app or Mac app, open **Customize → Skills**, click **Create**, then **Upload**, and choose the sim404 `SKILL.md`. Review and click **Create**.
3. Repeat for the sim404save `SKILL.md`.

**Mobile: paste the files**

Uploading isn't available in the mobile app, but you can create a skill by hand:

1. Open each file on GitHub and copy its contents.
2. In the Gemini app, open **Skills** and create a new skill manually.
3. Name it `sim404`. Paste everything below the `---` header into its instructions; if the app asks for a description, use the `description:` line from the header.
4. Repeat with the name `sim404save` and the sim404save file.

Either way, make sure both skills are switched on in the Skills page.

## Play

1. Start a chat. Type `@` and pick the skill: `@sim404`. If `@` doesn't bring it up, your account still has the older shortcut: use `/sim404`. Gemini can also pick it up on its own if you ask to play a Sim404 session.
2. Attach your World Foundation (`world.md`, if any), GM dossier and your saves: the latest stack summary, the last WSR it covers and any after it (or every WSR, before your first summary). Only those: anything attached is visible to the GM.
3. Send your opening situation, then `[initialise]`. The GM shows the command card; `[help]` shows it again anytime.
4. To save, use `@sim404save` (or `/sim404save` on the older shortcut). It asks whether you want the WSR, the Session Report (uses the most tokens) or both. Save the WSR as the next `wsr-NN.md` and the Session Report as `session-NN.md` in your campaign folder.

## Tips and tricks

**Save at natural breaks.** On long chats, Gemini quietly condenses earlier messages to make room, and details get lost before you save. Save at the end of a scene or before a time skip, not when the chat already feels long.

**Fork to recover or branch.** If a save seems to have missed something after a long chat, or you want to try a different path, go back to an earlier message, start a new branch of the chat from there, and run `@sim404save`. You get a WSR from that point. ChatGPT may let you do the same.

**Mobile allows 10 files per upload.** Plan for it: World Foundation, premise and dossier already take three. Stack summaries keep the rest down to the summary and a few WSRs.

**Build stack summaries in a fresh chat.** Upload only the previous summary and the WSRs since, then run `@sim404save stack`.

## Updating

Gemini skills don't update themselves. When a new Sim404 version comes out, get the two `SKILL.md` files again. On web or Mac, open each skill in **Customize → Skills** and use **Replace skill**. On mobile, edit each skill and paste the new contents over the old.

## Coming from a Gem

Google is replacing Gems with skills. On personal accounts, Gems became read-only on November 17, 2026 and are removed on December 17, 2026. A converted Sim404 Gem keeps the old ruleset it was built with; install the current skills above instead, and download any knowledge files you want to keep (dossiers, WSRs) before the removal date. See [Google's transition page](https://support.google.com/gemini/answer/18560919).

Older Gemini-tuned versions are in [`versions/variants/`](../versions/variants/) (for example `weaver-6.8-gemini.md`). To use one, create a skill manually in **Customize → Skills** and paste the file into its instructions.
