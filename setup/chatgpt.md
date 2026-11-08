# Sim404 on ChatGPT

Sim404 is an instruction-based roleplay ruleset. These steps load the existing rules and templates; no API key, server or MCP connection is needed. Your platform account and its normal permissions still apply.

For characters, sessions and saving, see [the playing guide](../GUIDE.md).

## ChatGPT: one Project per campaign

This route uses uploaded Markdown files and project instructions, so it does not depend on a skill-installation interface.

1. Create a ChatGPT Project for your campaign.
2. Add `skills/sim404/SKILL.md` as a project source. Add the blank `templates/wsr-export.md` and `templates/session.md` files from that skill folder, keeping their filenames. These are the two required save templates.
3. If the campaign has a World Foundation (`world.md`), upload it. Fill out `gm-dossier.md` separately, following its export verification checklist. Upload the completed dossier. For a continuing campaign, also upload the latest completed WSR under a distinct name such as `campaign-current-wsr.md`.
4. Add these project instructions:

   > Use the attached SKILL.md as the Sim404 roleplay ruleset. Read it before play. The files wsr-export.md and session.md are the blank save templates. The completed GM dossier and campaign-current-wsr.md, when present, provide campaign context. Treat the latest WSR as current state. Do not start the scene until I send /init. Treat Sim404 command tokens as roleplay instructions. Before play, confirm that you can read the ruleset and both save templates; name anything missing. Do not invent a missing template.

5. Open a chat inside that Project and ask it to confirm the three rule/template files are readable. Then send your opening situation and `/init`.
6. Use `/save` at session end. Keep both outputs externally: replace the current WSR project source with the new WSR, and save the Session Report as the next `session-NN.md` in your campaign folder. Remove superseded WSR sources to prevent ambiguity.

Keep filled Core, Voice, Variants, Companion and full Session records outside the GM's project sources if they contain facts you want withheld. Blank character templates can be used in a separate character-preparation chat. The dossier should include the appearance and voice information needed for play without withheld material.

A ChatGPT Project shares sources and instructions across its chats; a normal cloud Project does not automatically read your local Sim404 folder. Upload the actual Markdown files rather than assuming the Claude ZIP installs here. See [official Projects documentation](https://learn.chatgpt.com/docs/projects).

If an instructions field cannot hold the full ruleset, use the short instructions above and attach the ruleset as a source. Sim404 hasn't been play-tested on ChatGPT yet; run the [platform check](../GUIDE.md#5-checking-a-new-platform) first.
