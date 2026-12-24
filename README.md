# Sim404

*A world simulator.*

Sim404 is a GM ruleset for AI roleplay. The AI runs a consistent world instead of steering scenes toward tropes or a satisfying story beat: NPCs act from what they know and the last thirty seconds, things stay where they were left, and nothing arrives because the scene "needs" it.

Formerly **Weaver** (versions 1.0–7.2). The current version is **Sim404 7.6.7**. It comes as two skills: **sim404** runs the game, **sim404save** writes the save files.

## Use it

**Claude Code** — two commands:

```
/plugin marketplace add qualitycontrolbureau/sim404
/plugin install sim404@sim404
```

**Claude app (web, desktop, mobile):** on a paid plan, **Customize → Plugins → Add → Add marketplace** → `qualitycontrolbureau/sim404`, then install sim404; it updates itself and includes both skills. Full steps: [setup/claude.md](setup/claude.md).

**ChatGPT:** use a Project with the ruleset and the save skill. See [setup/chatgpt.md](setup/chatgpt.md).

**Gemini:** add the two `SKILL.md` files (sim404 and sim404save) as skills: upload on web or Mac, paste on mobile. See [setup/gemini.md](setup/gemini.md).

**Codex:** load the files for a session, or optionally copy both skills into a supported skill folder. See [setup/codex.md](setup/codex.md).

**Other platforms:** see [`setup/`](setup/), or paste `skills/sim404/SKILL.md` (below the `---` header) as the instructions, and add `skills/sim404save/SKILL.md` and `skills/sim404/templates/` as knowledge files.

**[GUIDE.md](GUIDE.md)** covers playing on any platform: building a character, where to keep your files, starting a session, and what the save files are for. Older versions are in `versions/`; see [CHANGELOG.md](CHANGELOG.md) for which suits which model.

## Commands

| Command | Effect |
|---|---|
| `[initialise]` | Initialize or re-initialize world state, and show the command card. `[initialize]` and `[init]` work too |
| `[help]` | Show the command card anytime |
| `[pause]` | Freeze in-world time until resumed |
| `[state]` | Show the Short Registry (current world state) |
| `[override]` | Manual GM override of an adjudication |
| `/sim404save` | Asks which save you want: WSR Export (GM handoff, fog of war kept), Session Report (full campaign record, uses the most tokens), or both. `/save` redirects here |
| `/sim404save wsr` / `session` / `both` | Skips the question |
| `/sim404save stack` | Stack summary, built in a fresh chat every five WSRs |
| `[anything else in brackets]` | Talk to the GM out of character: a question, comment or context. `[[double]]` works too |

## Layout

```
skills/sim404/SKILL.md      the current ruleset (Sim404 7.6.7)
skills/sim404/templates/    character, dossier, world and save templates
skills/sim404save/SKILL.md  the save skill (WSR, Session Report and Stack Summary, templates built in)
.claude-plugin/             makes this repo installable as a Claude Code plugin
setup/                      per-platform setup (claude.md, chatgpt.md, gemini.md, codex.md)
versions/                   every earlier Weaver version, paste-ready
versions/variants/          experiments and platform forks (Gemini, Meridian, Velón, …)
examples/                   filled examples (snow-white/world.md)
```

## Recommended models

From the author's own play. Results vary by campaign, and models change.

| Platform | Model | Effort | Notes |
|---|---|---|---|
| Claude | Opus 5.5 | Medium | Low tends to drift into centering the PC |
| Gemini | Gemini 4 Neon | Medium | |

Claude Opus 5.6 is new and still being tested. In one campaign so far, its prose and tracking were better than 5.5's, but it steered the whole campaign in one direction.

## Problems and suggestions

Sim404 is a ruleset, so problems show up as the GM doing something it shouldn't: steering the story, forgetting state, piling trouble on the PC, NPCs knowing things they couldn't. If you run into one, or have an idea, [open an issue](https://github.com/qualitycontrolbureau/sim404/issues).

A useful report has:

- **Version and platform:** the Sim404 version (top of `SKILL.md`) and the model or app you played on.
- **What happened:** the turn or turns where it went wrong. A short excerpt is enough.
- **What you expected:** what the rules say should have happened, if you know which rule.
- **How often:** once, or every time in that kind of scene. If you tried another model, say whether it did the same.

Trim excerpts to what shows the problem. Don't post anything from your roleplay you wouldn't want public.

Suggestions for rules, templates or platform setup are welcome the same way.

## License

Sim404 is licensed under [CC BY-NC 4.0](LICENSE): you may share and adapt it, including platform forks and variants, with credit, but not for commercial purposes.
