# Playing Sim404

## Quick start

1. Paste [`skills/sim404/SKILL.md`](skills/sim404/SKILL.md) (everything below the `---` header) into a new chat with any AI.
2. Open in medias res: drop your character into the middle of a scene and act.

   > It's raining. I'm halfway up the fire escape with a stolen ledger under my coat when the window above me slides open.

That's enough to play. Everything below makes it better: a dossier gives the GM your character, saves let you continue in a new chat.

## Proper setup

To install Sim404 so you don't paste it every time, see the setup for your platform in [`setup/`](setup/):

- [Claude](setup/claude.md) — app, Claude Code, Projects
- [ChatGPT](setup/chatgpt.md) — Project sources, session setup and saves
- [Gemini](setup/gemini.md) — upload both skills, play and save
- [Codex](setup/codex.md) — session-only loading or optional local skill installation

**Any other chat AI**: put `SKILL.md` into the instructions field, and add [`skills/sim404save/SKILL.md`](skills/sim404save/SKILL.md) (the save skill) and the files in `skills/sim404/templates/` as knowledge files so saves work. If the current version misbehaves on your model, try an older one from `versions/`; the [changelog](CHANGELOG.md) notes which were built for which platform.

## 1. Build your character (once)

Fill these in for your PC. Each template's filled copy goes in your character's folder (see below).

| Template | Filled copy | What it holds |
|---|---|---|
| `character-core.md` | `core.md` | Immutable facts: classification, history, classified skills and incidents |
| `character-voice.md` | `voice.md` | Baseline speech: register, tone, verbal habits |
| `character-variants.md` | `variants.md` | How the character shifts under specific circumstances (only what changes from Core and Voice) |
| `character-companion.md` | `companions/<name>.md` | A recurring NPC attached to the PC, documented deeply enough to play consistently |

For a campaign with its own setting, also fill in `world.md` (the World Foundation): how the world works, its factions, NPC baselines, history and standing threats. It changes only between arcs; everything that changes in play goes in the WSR. See [`examples/snow-white/world.md`](examples/snow-white/world.md) for a filled one.

## Where to keep your files

Your character and campaign files are yours, not the GM's. Keep them somewhere outside the AI: a notes app like Obsidian, or a folder on Google Drive, iCloud or OneDrive. Then you have them on every device and can copy out just what a session needs.

Characters live in their own folders, so one character can play in several campaigns. Each campaign gets a folder for its dossier, openers, sessions and WSRs:

```
Characters/
  <name>/
    core.md
    voice.md
    variants.md
    companions/
      <companion>.md
Campaigns/
  <campaign>/
    world.md           → to the GM (optional)
    dossier.md         → to the GM
    opener.md          → to the GM (optional)
    session-01.md      your record
    wsr-01.md          → to the GM
    session-02.md      your record
    wsr-02.md          → to the GM (see the table below)
    stack-01.md        → to the GM (replaces wsr-01 to 05 for loading)
```

| File | Give it to the GM? |
|---|---|
| `world.md` | Yes, if the campaign has one. If it and the WSRs disagree about the present, the newest WSR wins |
| `dossier.md` | Yes, at the start of each session |
| Every `wsr-NN.md` | Yes, when continuing, oldest first. Before your first stack summary, all of them. After one, only the last WSR it covers and any after it |
| `stack-NN.md` | Yes, the latest one only. It replaces the earlier WSRs it covers |
| `opener.md` | Optional, for an in medias res start |
| `core`, `voice`, `variants`, companions | No. The dossier is built from them with classified material stripped |
| `session-NN.md` | No. They're the full record, and the GM would use what it shouldn't know |

## 2. Start a session

A dossier is optional (an in medias res opener works without one) but it gives the GM your character's appearance, relationships and what they know, so it gets them right from the first turn.

1. Fill in `gm-dossier.md` from Core + the variant you're playing. Work through its **Export Verification** checklist: strip anything classified and anything the GM shouldn't know yet.
2. Open a new chat with Sim404 loaded. Paste the dossier in, and, if you're continuing, your latest stack summary, the last WSR it covers and any WSRs after it (or every WSR in order, if you haven't built a summary yet).
3. Type `[initialise]`. The GM shows the command card, then starts.

Anything in `[square brackets]` goes to the GM out of character: a question, a comment, or context (where is everyone, what's the geometry of this room, what does that NPC actually want). No in-world time passes. Commands are brackets too:

| Command | Does |
|---|---|
| `[state]` | Quick look at the current world state |
| `[pause]` | Freeze in-world time until you resume |
| `[override]` | Overrule the GM's last ruling |
| `[help]` | Show the command card again |
| `/sim404save` | Save: asks WSR, Session Report or both |

## 3. Save at the end: two files, two readers

Saves come from the companion **sim404save** skill. Type `/sim404save` (or `/save`) and it asks which you want: the WSR, the Session Report, or both. They are deliberately different.

The Session Report uses the most tokens because it is much more expansive, so if the chat is running long, save the WSR first. To skip the question, type `/sim404save wsr`, `/sim404save session` or `/sim404save both`.

| | **World State Report** (`wsr-export.md`) | **Session Report** (`session.md`) |
|---|---|---|
| **Reader** | The next GM instance | You, and the campaign |
| **Holds** | Current world state only — what the next chat needs to pick up the scene | Everything that happened, in detail |
| **Fog of war** | Kept. It leaves out facts the GM shouldn't be holding, so the next instance can't leak them into play | None — it's your record |
| **Where it goes** | `wsr-NN.md`, then into the next chat as the handoff | `session-NN.md`, one per session; keep them all |

Don't "fix" the WSR by adding more facts to it. Its gaps are the point: an AI that knows everything will use it.

The GM can't tell how long the chat is, so it never saves on its own. Save at natural breaks, such as the end of a scene, a time skip, or before a big decision, rather than waiting until the chat feels long. Some apps quietly condense long chats, and details are lost before you save (see your platform's setup page).

### Stack summaries (every five WSRs)

WSRs pile up, and every one is another file to load. Every fifth WSR, the save offers to build a **stack summary**: one file that condenses your earlier WSRs into history, cast, canon, corrections and open promises.

**Build it in a fresh chat.** Open a new chat with Sim404 loaded, upload your previous stack summary (if you have one) and every WSR since, and type `/sim404save stack`. If a WSR is missing from the chain, it tells you which one and stops.

**It has no current state**, so always load it with the last WSR it covers:

| You have | Load |
|---|---|
| WSRs 01–05, built `stack-01` | `stack-01` + `wsr-05` |
| Played on to WSR-07 | `stack-01` + `wsr-05` + `wsr-06` + `wsr-07` |
| Reached WSR-10, built `stack-02` from `stack-01` + WSRs 06–10 | `stack-02` + `wsr-10` |

**Keep every WSR.** The summary decides what you load, not what you keep.

## 4. Full transcripts (optional)

Sim404 doesn't keep raw transcripts; the Session Report is the record. If you want the full conversation anyway (useful on models that summarize poorly), export it from your chat app and keep it with your campaign notes rather than feeding it back to the GM.

## 5. Checking a new platform

Before you rely on a campaign on a platform Sim404 hasn't been tested on:

1. Ask the GM to confirm it can read the ruleset and the sim404save skill, without starting play.
2. Start a small scene; use `[state]` and confirm it shows the Short Registry only.
3. Ask a `[bracketed]` out-of-character question without acting; confirm no in-world time passes.
4. Use `/sim404save both`; confirm it produces both files and doesn't invent facts.
5. Start a fresh chat with only the ruleset, save skill, templates, dossier and saved WSR. Check positions, elapsed time, gear and who knows what.
