# Setting up and playing Sim404

## 1. Load the ruleset

**Claude app (web, desktop, mobile)** — works on every plan:
1. Turn on **Settings → Capabilities → Code execution and file creation** (skills need it).
2. Download `sim404-skill.zip` from the repo's Releases page (or build it yourself with `sh scripts/package-skill.sh`).
3. Go to **Customize → Skills**, click **+** → **Create skill** → **Upload a skill**, and choose the zip.
4. Make sure Sim404 is toggled on. Then just ask to play ("let's start a Sim404 session") or type `/init`. Claude loads the skill when your request matches; if it doesn't, say "use the Sim404 skill".

**Claude Code:** run `/plugin marketplace add OWNER/sim404`, then `/plugin install sim404@sim404`. Start it with `/sim404:sim404`, or just ask to play. `/plugin marketplace update sim404` pulls new versions.

**Claude Project without the skill:** paste `SKILL.md` into the project instructions and add the templates as project files. Uploading the skill is better: it updates in one place and works in every project (see [one Project per campaign](#recommended-on-claude-one-project-per-campaign)).

**Gemini Gem / ChatGPT custom GPT / other chat AI:** paste everything in `skills/sim404/SKILL.md` below the `---` header block into the instructions field. Add the files in `skills/sim404/templates/` as knowledge files so `/save` can find them. If the current version misbehaves on your model, try an older one from `versions/` — the [changelog](CHANGELOG.md) notes which were built for which platform.

## 2. Build your character (once)

Fill these in for your PC. They are yours, not the GM's — keep them in your own notes.

| Template | What it holds |
|---|---|
| `core.md` | Immutable facts: classification, history, classified skills and incidents |
| `voice.md` | Baseline speech: register, tone, verbal habits |
| `variants.md` | How the character shifts under specific circumstances (only what changes from Core and Voice) |
| `companion.md` | A recurring NPC attached to the PC, documented deeply enough to play consistently |

## 3. Start a session

1. Fill in `gm-dossier.md` from Core + the variant you're playing. Work through its **Export Verification** checklist: strip anything classified and anything the GM shouldn't know yet.
2. Open a new chat with Sim404 loaded. Paste the dossier in, and the latest WSR export if you're continuing.
3. Type `/init`.

### Recommended on Claude: one Project per campaign

Skills belong to your account and work inside any Project, so a Project can do the session setup for you.

1. Create a Project named after the campaign.
2. Add as project files: the **GM dossier** and the **latest WSR export**. Only those two — Core, Variants and the Sessions file hold classified facts and the full record, and anything in project files is visible to the GM in every chat.
3. Paste this into the Project instructions:

   > Every chat in this project is a Sim404 session. Use the Sim404 skill. The GM dossier and the latest WSR export are in the project files: treat them as canon and pick up from the WSR's current world state. Wait for my `/init` before starting.

4. After each `/save`, replace the old WSR in the project files with the new one, and append the Session Report to your Sessions file outside the Project.

Each new chat in the Project then starts already loaded: type `/init` and play.

Use `[square brackets]` to ask the GM something out of character (where is everyone, what does that NPC actually want). Use `/state` for a quick look at the current world state.

## 4. Save at the end — two files, two readers

`/save` always produces both of these. They are deliberately different.

| | **WSR Export** (`wsr-export.md`) | **Session Report** (`session.md`) |
|---|---|---|
| **Reader** | The next GM instance | You, and the campaign |
| **Holds** | Current world state only — what the next chat needs to pick up the scene | Everything that happened, in detail |
| **Fog of war** | Kept. It leaves out facts the GM shouldn't be holding, so the next instance can't leak them into play | None — it's your record |
| **Where it goes** | Upload into the next chat as the handoff | Append to your campaign's Sessions file; never edit old entries |

Don't "fix" the WSR by adding more facts to it. Its gaps are the point: an AI that knows everything will use it.

The GM can't tell how long the chat is, so it never saves on its own. Type `/save` before the conversation gets too long.

## 5. Full transcripts (optional)

Sim404 doesn't keep raw transcripts — the Session Report is the record. If you want the full conversation anyway (useful on models that summarize poorly), export it from your chat app or use a chat-export tool, and keep it with your campaign notes rather than feeding it back to the GM.
