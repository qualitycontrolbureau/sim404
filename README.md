# Sim404

*A world simulator. Story not found.*

Sim404 is a GM ruleset for AI roleplay. The AI runs a consistent world instead of steering scenes toward tropes or a satisfying story beat: NPCs act from what they know and the last thirty seconds, things stay where they were left, and nothing arrives because the scene "needs" it.

Formerly **Weaver** (versions 1.0–7.2). The current version is **Sim404 7.2**.

## Use it

**Claude:** copy `skill/sim404/` into `~/.claude/skills/sim404/`, or upload it as a skill. Start with `/init`.

**Gemini Gem, ChatGPT, or any chat AI:** paste `skill/sim404/SKILL.md` (below the `---` header) as the instructions, and add `skill/sim404/templates/` as knowledge files.

**[SETUP.md](SETUP.md)** walks through building a character, starting a session, and what the two save files are for. Older versions are in `versions/`; see [CHANGELOG.md](CHANGELOG.md) for which suits which model.

## Commands

| Command | Effect |
|---|---|
| `/init` | Initialize or re-initialize world state |
| `/pause` | Suspend beat generation for a turn |
| `/state` | Show the Short Registry (current world state) |
| `/save` | WSR Export (GM handoff, fog of war kept) + Session Report (full campaign record) |
| `/override` | Manual GM override of an adjudication |
| `[text in brackets]` | Out-of-character question to the GM |

## Layout

```
skill/sim404/SKILL.md     the current ruleset (Sim404 7.2)
skill/sim404/templates/   character, dossier and save templates
versions/                 every earlier Weaver version, paste-ready
versions/variants/        experiments and platform forks (Gemini, Meridian, Velón, …)
```
