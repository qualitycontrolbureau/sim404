# Sim404 on ChatGPT

Sim404 is an instruction-based roleplay ruleset. These steps load the existing rules and templates; no API key, server or MCP connection is needed. Your platform account and its normal permissions still apply.

For characters, sessions and saving, see [the playing guide](../GUIDE.md).

## ChatGPT: one Project per campaign

This route uses uploaded Markdown files and project instructions, so it does not depend on a skill-installation interface.

1. Create a ChatGPT Project for your campaign.
2. Add `skills/sim404/SKILL.md` as a project source. Add `skills/sim404save/SKILL.md` as a second source, renamed to `sim404save.md` so the two files have different names. It is the save skill, with both save templates built in.
3. If the campaign has a World Foundation (`world.md`), upload it. Fill out `gm-dossier.md` separately, following its export verification checklist. Upload the completed dossier. For a continuing campaign, also upload your saves: the latest stack summary, the last WSR it covers and any after it (or every WSR, before your first summary).
4. Add these project instructions:

   > Use the attached SKILL.md as the Sim404 roleplay ruleset. Read it before play. The attached sim404save.md generates saves: follow it when I send /save or /sim404save. The completed GM dossier and the numbered WSR files, when present, provide campaign context. Read the stack summary first if there is one, then the WSRs in order; the highest-numbered WSR is the current state and wins where they disagree. Do not start the scene until I send [initialise]. Treat Sim404 command tokens as roleplay instructions. Before play, confirm that you can read the ruleset and sim404save.md; name anything missing. Do not invent a missing template.

5. Open a chat inside that Project and ask it to confirm the ruleset and save files are readable. Then send your opening situation and `[initialise]`.
6. Use `/sim404save` (or `/save`) at session end. It asks whether you want the WSR, the Session Report (uses the most tokens) or both; `/sim404save both` skips the question. Keep both outputs externally: add the new WSR as a project source (keep the earlier ones), and save the Session Report as the next `session-NN.md` in your campaign folder. Keep every WSR: earlier ones hold the earlier sessions' narratives. Every fifth WSR, build a stack summary in a new chat (see the [guide](../GUIDE.md#stack-summaries-every-five-wsrs)), then swap it in for the WSRs it replaces, keeping the last one.

Keep filled Core, Voice, Variants, Companion and full Session records outside the GM's project sources if they contain facts you want withheld. Blank character templates can be used in a separate character-preparation chat. The dossier should include the appearance and voice information needed for play without withheld material.

A ChatGPT Project shares sources and instructions across its chats; a normal cloud Project does not automatically read your local Sim404 folder. Upload the actual Markdown files rather than assuming the Claude plugin installs here. See [official Projects documentation](https://learn.chatgpt.com/docs/projects).

If an instructions field cannot hold the full ruleset, use the short instructions above and attach the ruleset as a source. Sim404 hasn't been play-tested on ChatGPT yet; run the [platform check](../GUIDE.md#5-checking-a-new-platform) first.
