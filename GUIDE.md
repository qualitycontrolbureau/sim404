# Playing Sim404

This guide works on any platform. To load Sim404 first, see the setup for yours in [`setup/`](setup/):

- [Claude](setup/claude.md) — app, Claude Code, Projects

**Any other chat AI** (Gemini Gem, ChatGPT custom GPT, …): paste `skills/sim404/SKILL.md` below the `---` header block into the instructions field, and add the files in `skills/sim404/templates/` as knowledge files so `/save` can find them. If the current version misbehaves on your model, try an older one from `versions/`; the [changelog](CHANGELOG.md) notes which were built for which platform.

## 1. Build your character (once)

Fill these in for your PC.

| Template | What it holds |
|---|---|
| `core.md` | Immutable facts: classification, history, classified skills and incidents |
| `voice.md` | Baseline speech: register, tone, verbal habits |
| `variants.md` | How the character shifts under specific circumstances (only what changes from Core and Voice) |
| `companion.md` | A recurring NPC attached to the PC, documented deeply enough to play consistently |

## Where to keep your files

Your character and campaign files are yours, not the GM's. Keep them somewhere outside the AI: a notes app like Obsidian, or a folder on Google Drive, iCloud or OneDrive. Then you have them on every device and can copy out just what a session needs.

| File | Give it to the GM? |
|---|---|
| GM dossier | Yes, at the start of each session |
| Latest WSR export | Yes, when continuing |
| Core, Voice, Variants, Companion | No. The dossier is built from them with classified material stripped |
| Sessions file | No. It's the full record, and the GM would use what it shouldn't know |

## 2. Start a session

1. Fill in `gm-dossier.md` from Core + the variant you're playing. Work through its **Export Verification** checklist: strip anything classified and anything the GM shouldn't know yet.
2. Open a new chat with Sim404 loaded. Paste the dossier in, and the latest WSR export if you're continuing.
3. Type `/init`.

Use `[square brackets]` to ask the GM something out of character (where is everyone, what does that NPC actually want). Use `/state` for a quick look at the current world state.

## 3. Save at the end: two files, two readers

`/save` always produces both of these. They are deliberately different.

| | **WSR Export** (`wsr-export.md`) | **Session Report** (`session.md`) |
|---|---|---|
| **Reader** | The next GM instance | You, and the campaign |
| **Holds** | Current world state only — what the next chat needs to pick up the scene | Everything that happened, in detail |
| **Fog of war** | Kept. It leaves out facts the GM shouldn't be holding, so the next instance can't leak them into play | None — it's your record |
| **Where it goes** | Into the next chat as the handoff | Appended to your Sessions file; never edit old entries |

Don't "fix" the WSR by adding more facts to it. Its gaps are the point: an AI that knows everything will use it.

The GM can't tell how long the chat is, so it never saves on its own. Type `/save` before the conversation gets too long.

## 4. Full transcripts (optional)

Sim404 doesn't keep raw transcripts; the Session Report is the record. If you want the full conversation anyway (useful on models that summarize poorly), export it from your chat app and keep it with your campaign notes rather than feeding it back to the GM.
