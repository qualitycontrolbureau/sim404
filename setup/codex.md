# Sim404 on Codex

Sim404 is an instruction-based roleplay ruleset. These steps load the existing rules and templates; no API key, server or MCP connection is needed. Your platform account and its normal permissions still apply.

For characters, sessions and saving, see [the playing guide](../GUIDE.md).

## Codex: load once without installing

For an occasional session, open a dedicated campaign folder in Codex. Place copies of the `sim404` and `sim404save` skill folders there, plus only your World Foundation (if any), approved dossier and every WSR so far. Ask:

> Read sim404/SKILL.md as the ruleset for this roleplay session and resolve its template paths relative to sim404/. Read sim404save/SKILL.md as the save procedure for /save and /sim404save, and confirm both files are readable. Use only the supplied dossier and WSRs as campaign context; read the stack summary first if there is one, then the WSRs in order, and the newest wins where they disagree. Wait for [initialise] before play. Do not install anything or change files; return saves in chat.

This is explicit file loading, not registered skill installation. Do not attach your private character archive if you want its contents withheld from the GM.

## Codex: install the skill locally (optional)

Copy both skill directories, `skills/sim404` (including `templates/`) and `skills/sim404save`, into either:

- A campaign's `.agents/skills/` directory for project-scoped use; or
- Your user-level `~/.agents/skills/` directory for availability across projects.

The installed layout must be:

```text
.agents/skills/sim404/
  SKILL.md
  templates/
    character-companion.md
    character-core.md
    character-variants.md
    character-voice.md
    gm-dossier.md
    session.md
    world.md
    wsr-export.md
.agents/skills/sim404save/
  SKILL.md
```

Open the campaign folder as Codex's primary project folder. Ask Codex to use the `sim404` skill explicitly. Confirm both `sim404` and `sim404save` appear; restart Codex if discovery has not refreshed. Current official documentation lists `.agents/skills` as the local discovery location; a standalone top-level `skills/` folder in this Claude package is not that discovery location. See [official skill documentation](https://learn.chatgpt.com/docs/build-skills).

Start with the dossier, your latest stack summary, the last WSR it covers and any after it (or all WSRs in order) if continuing, and `[initialise]`. Sim404's in-game commands use square brackets so they don't clash with Codex's own `/` commands (Codex has a built-in `/init`). These are instructions interpreted by the model, not executable commands supplied by this repository.

Keep saves in chat unless you explicitly want Codex to write them to campaign files. To undo a manual installation, remove only the copied `sim404` and `sim404save` skill directories. Keep campaign saves separately. To update it, replace those copied skill directories with the new version and recheck discovery and templates.

The repository's `.claude-plugin` manifests and Claude `/plugin` commands are not a Codex installer. A separate OpenAI plugin package is optional for future distribution; direct skill copying is enough for local use.
