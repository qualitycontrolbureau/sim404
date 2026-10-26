# Sim404

*A world simulator. Story not found.*

Sim404 is a GM ruleset for AI roleplay. The AI runs a consistent world instead of steering scenes toward tropes or a satisfying story beat: NPCs act from what they know and the last thirty seconds, things stay where they were left, and nothing arrives because the scene "needs" it.

Formerly **Weaver** (versions 1.0–7.2). The current version is **Sim404 7.2**.

## Use it

**Claude (skill):** copy `skill/sim404/` into your skills folder (`~/.claude/skills/sim404/`) or upload it as a skill in Claude. Start a session with `/init`.

**Gemini Gem, ChatGPT, or any chat AI:** open `skill/sim404/SKILL.md`, copy everything below the `---` header block, and paste it as the Gem's / custom GPT's instructions. Add the files in `skill/sim404/templates/` as knowledge files so `/save` can use them.

Older versions are in `versions/`. Some behave better on some models; see [CHANGELOG.md](CHANGELOG.md).

## Commands

| Command | Effect |
|---|---|
| `/init` | Initialize or re-initialize world state |
| `/pause` | Suspend beat generation for a turn |
| `/state` | Show the Short Registry (current world state) |
| `/save` | WSR Export + Session Report, using the templates |
| `/override` | Manual GM override of an adjudication |
| `[text in brackets]` | Out-of-character question to the GM |

## Layout

```
skill/sim404/SKILL.md     the current ruleset (Sim404 7.2)
skill/sim404/templates/   save, dossier, companion, voice and session templates
versions/                 every earlier Weaver version, paste-ready
versions/variants/        experiments and platform forks (Gemini, Meridian, Velón, …)
```
