# Changelog

Sim404 was called **Weaver** up to and including 7.2. Every version is in `versions/` and can be pasted into a chat AI as-is (on Gemini, into a manually created skill; Gems are being retired).

**Built for** is the platform the version was written and tested on. **Works best** is for the author to fill in: which versions actually ran well, and where.

## Sim404

| Version | Built for | What changed | Works best |
|---|---|---|---|
| **Sim404 7.6.7** | Claude | Ruleset unchanged. GM Dossier v3 renames "Leads/Hooks & Open Situations" to "Latent World State — Not Active Objectives" (see TEMPLATES-CHANGELOG.md). Gemini setup: skills are called with `@`, `/` as the older shortcut. README: new Recommended models section. | |
| Sim404 7.6.6 | Claude | WSR v7 and Stack Summary v2 add a CANON SOURCE header field (see TEMPLATES-CHANGELOG.md). Law of Fictional Integrity: NPC dialogue does not deliver the GM's safety advice or preferred course of action (the Tavor rule: added after Claude used every NPC to talk the PC out of active danger). | |
| Sim404 7.6.5 | Claude | Archetype collapse runs both ways: softening into a support piece and hardening into a pressure machine are named as the same failure, flattening an NPC to serve the PC or the scene. People carry competing goals; one leads while others wait, surface or drop (NPC Momentum, Goal Revision). Goal Revision: a claim the NPC can check against their own memory or knowledge is verified when it checks out. | |
| Sim404 7.6.4 | Claude | README: new Problems and suggestions section on reporting issues. Ruleset unchanged. | |
| Sim404 7.6.3 | Claude | Turn ending rewritten: stop where the turn actually lands; end on pressure only if it is already in motion, otherwise let the scene settle on a physical or sensory detail. Rest and quiet are valid end states; "Do not bring the turn to rest" removed, and no pressure, obstacle or interruption is added to make an ending. "Never the PC alone" folded into Resolution: the world shows in motion through due activity, physical change, elapsed time or ambient environment, and no actor or obstacle is added to fill a quiet turn. Template footers now carry only the template's own version. | |
| Sim404 7.6.2 | Claude | Partial rollback of NPC stacking: 7.4.4's "not every NPC acts every turn" restored; momentum no longer advances every goal every turn. Seeding only on entering, change or looking; objects persist silently and return only on interaction (PC or NPC), change or relevance. New **Changes, not state** rule: unchanged positions, holds, weapons and postures are tracked silently, not restated. Final beat is the live pressure on the PC; "final line is a sensory detail" removed. Repeated descriptions don't count toward the 400-word floor. | |
| Sim404 7.6.1 | Claude | Templates: WSR v6 (no back-references to earlier WSRs, one home per fact, expired items dropped, CAMPAIGN FILES header field, stack-summary loading order, Exchanges between NPCs table for what NPCs tell each other on- and off-screen, GM CORRECTIONS section, Causal Trace physical only); session v4 (one file per /save, number matches the WSR, Awareness Level defined, "Emotional Register" renamed "Physical Signs", no back-references); World Foundation authority line names the stack summary and the Speech field gets guidance. New **Stack Summary** (`/sim404save stack`, template v1): built in a fresh chat from the previous summary and the WSRs since; holds timeline, the PC in play, defining exchanges, exchanges between NPCs, cast register, canon, GM corrections, ledger, closed threads and world facts established in play; earlier entries copy forward word for word. It has no current state, so it is always loaded with the last WSR it covers and any after it. Offered at every fifth WSR; stops if a WSR in the chain is missing. Ruleset Phase 5 gains the loading order: newest WSR for current state, stack summary for canon, cast and the PC in play, World Foundation for setting, dossier for the PC, GM corrections over all. Every save file is output in a code block so formatting survives mobile. Pre-commit check keeps the template copies in `templates/` and `sim404save` identical. Docs: stack summary section and loading table in the GUIDE; Gemini tips and tricks (natural breaks, forking to recover or branch, 10-file mobile limit); setup pages load the summary instead of every WSR. | |
| Sim404 7.6 | Claude | Saving split into its own skill, **sim404save** (`skills/sim404save/SKILL.md`, one file with both templates built in). It reads back through the chat and context to generate the files: `/sim404save` first asks whether to make the WSR, the Session Report or both, warning that the Session Report uses the most tokens; `/sim404save wsr`, `session` or `both` skips the question. `/save` in sim404 now redirects to it; Phase 5 explains the two files and where to get the skill. The plugin installs both skills. Templates in `skills/sim404/templates/` unchanged. Zip upload route and `scripts/package-skill.sh` removed; the marketplace plugin is the Claude install. New Gemini setup page (`setup/gemini.md`): the two SKILL.md files work as Gemini skills. In-game commands moved to brackets so they no longer clash with app commands (Claude Code and Codex have a built-in `/init`): `[initialise]`, `[state]`, `[pause]`, `[override]`, new `[help]`. Old slash forms still work. Anything else in brackets (or `[[double]]`) is OOC. A command card shows on the first initialise and on `[help]`. Saving stays `/sim404save`. Phase 3 rewritten as **The Turn**: the PC's action and the world run on one timeline, world events can interrupt a stated action partway, the world stays in motion around the PC, and the final beat belongs to the world. Paragraph minimum and "render in this order" removed; 400-word target kept. New **Prose & Narration** section for all narration: third person with the PC's name and pronouns, voice fits the world (a toned-down return of Weaver 6.0's Stylistic Anchoring), distinct NPC voices from canon or voice files, and continuous prose on every device including mobile. | |
| Sim404 7.5 | Claude | Beat engine replaced by **World Motion**. The world never waits for the PC: everything due in elapsed time advances, on- and off-screen, with no per-turn quota. Occurrence is decided before viewpoint; events never move toward the PC. Source rule: every change and obstacle follows from established state, this turn's events, or facts discovered in play. Collision, not quota: resistance only where something actually obstructs; at most one new independent source of trouble per turn, but due actions are never withheld. NPC-vs-NPC goals align, coexist or conflict and may stay dormant. Consequence Matrix: Clean first, plain Failure added, every cost names its cause. Primary Directive no longer prefers complication. Transitions rebuilt: the PC's choice sets the skip, the world keeps running, the skip ends on what needs the PC's decision, a declared stop, or actually waking (by senses and vigilance); arrival grants no immunity. Committed Action follows elapsed time and physical opposition. Apparent Age replaced by **Adulthood**: careful register only for children; age differences between adults never trigger it. WSR v5: Between NPCs and Routine fields, GM-only off-screen facts, NPCs recorded whether or not they involve the PC. | |
| Sim404 7.4.9 | Claude | Momentum in two tiers: **Adaptive Pursuit** (goal holds, method adapts to every new fact) and **Goal Revision** (aim changes from facts bearing on the NPC's own motives), with claim-vs-belief, cooperation-is-not-trust and timing rules. Goals advance with time and opportunity, not every turn. Damage changes method only. WSR v4: newest state sections replace earlier ones in full, new RESOLVED THIS SESSION section, private goals recordable under fog of war, knowledge by report allowed. One numbered WSR/session pair per `/save`. World template: goals may change at once; core traits stay the baseline. | |
| Sim404 7.4.8 | Claude | New **Goal Revision** rule under NPC Momentum: personality is fixed, goals are not. NPCs may add, drop or rewrite goals when they learn something, in their own manner, from in-world cause they know about; never from the PC's wishes or distress, and never as a route to softening. Damage Registered points to it. WSR Momentum column "Next logical step" renamed "Current intent" and marked as revisable. | |
| Sim404 7.4.7 | Claude | WSRs stack instead of replacing each other (template v3). Every chat loads all WSRs in order; each one's narrative covers its session only, so earlier dialogue is never re-compressed; state sections give the complete current truth, and the newest wins on conflict. Changed facts are written as plain new facts, not retraction lists. `SUPERSEDES` became `STACKS ON`, plus `WSR NUMBER`. `/save` keeps the WSR and Session Report as separate files. GUIDE and setup files updated. | |
| Sim404 7.4.6 | Claude | Narrative Fallacy narrowed to its real target: the GM must not decide what the story is about or steer toward a premise, theme or ending (examples given), but arcs may form from characters acting forward and from the player, and a moment that lands that way is allowed to land. The working-backward definition and all six bans are unchanged. | |
| Sim404 7.4.5 | Claude | Turn length: "at least 400 words" instead of "400–600 or more", and quiet turns fill out with environment instead of NPC business. | |
| Sim404 7.4.4 | Claude | Against NPC stacking: NPC Momentum now advances at the pace of time and opportunity, and not every NPC acts every turn (silence, routine and absence are valid); turns with nothing in motion stop on the scene as it stands instead of an added interruption; the WSR's NPC Momentum note says next steps wait for opportunity, not the first turn of the next session. | |
| Sim404 7.4.3 | Claude | New `world.md` template (World Foundation): fixed setting canon — premise, world physics with capabilities and limits, hard limits, factions, NPC baselines with competing demands, history with evidence, social fabric, standing threats, canon boundaries. Filled example in `examples/snow-white/world.md`. GUIDE and setup files list it as a GM file. | |
| Sim404 7.4.2 | Claude | Templates v2. Instructions moved into `<!-- -->` comments, and `/save` now outputs only the filled form. WSR rewritten to record without editorializing (observed behavior instead of emotional states, stance as established facts, Open Situations instead of story threads, physical scene snapshot), uses the Short Registry field names, and adds SUPERSEDES / DOSSIER header fields plus NPC Momentum (with competing demands), News in Transit and Active Clocks. Dossier: neutral stance and leads wording, canonical field names, content-boundary field. Session: paired-WSR and dossier fields, clocks and news in transit. Ruleset unchanged apart from the `/save` output line. | |
| Sim404 7.4 | Claude | Against 7.3's over-pressure: **Momentum first** (existing NPC pressure on the PC is the turn's beat; no new beat until those threads land), the pressure-over-opportunity tiebreaker replaced by "most supported by circumstances and causality", new **Information Latency** rule (factions can't react before news could reach them), and **Friction** applies only to actions against resistance (ordinary feasible actions resolve as Clean Success). Installable as a Claude app plugin. | |
| Sim404 7.3 | Claude | **PC Age Default** (the PC is an adult unless set up otherwise); Law of Continuity cuts past content outside the world's boundary instead of breaking frame. Failed in testing: stacked Pressure Beats and near-constant failure or cost on Claude; more Narrative Fallacy breaks on ChatGPT. Archived with notes in `versions/sim404-7.3.md`. | Claude over ChatGPT |
| Sim404 7.2 | Claude | Renamed from Weaver 7.2 and packaged as a Claude skill and Claude Code plugin (`skills/sim404/`). `/save` now points at the bundled templates. WSR Export description reworded so it matches the WSR template (current state plus the exchanges that shaped what each character knows). "WSR" spelled out as World State Report; Short Registry described as its in-play miniature; Session Reports are one file per session. Templates renamed (`character-core`, `character-voice`, `character-variants`, `character-companion`), given version footers (v1, marking them as unchanged since 7.2), and the WSR template now tells the GM to carry forward everything still true. Ruleset otherwise identical to Weaver 7.2. | |

## Weaver 7.x

| Version | Built for | What changed | Works best |
|---|---|---|---|
| 7.2 | Claude | Apparent Age: NPCs use a more careful handling register only when the PC is clearly, substantially younger; otherwise peers treat each other as peers. Counter-Strategy wording tightened. | |
| 7.1.5 | Claude | The careful register now governs force and handling only (how hard an NPC grabs, how they speak), not whether they act. | |
| 7.1.4 | Claude | Turn length target: 400–600+ words; tense or fast beats don't shorten the turn. | |
| 7.1.3 | Claude | Minor wording cleanup of Observable Information Adaptation. | |
| 7.1.2 | Claude | Observable Information Adaptation marked and refined. | |
| 7.1.1 | Claude | Added Observable Information Adaptation (NPCs react to what they can see of the PC), Law of Committed Action (physical NPC actions complete within the turn), Damage Registered, Not Rewarded. | |
| 7.0.1 | Claude | Phase 3 Prose Rendering folded into a render order: the world moves first, then the action resolves. | |
| 7.0.0 | Claude | 7.x rewrite: Narrative Fallacy as the core failure, phase-based operational loop, Hard Laws. | |

## Weaver 6.x and earlier

| Version | Built for | What changed | Works best |
|---|---|---|---|
| 6.11 | Claude | "6.99 Meridian Claude edition" | |
| 6.10 | Claude | "6.99 Meridian Claude edition" | |
| 6.8 | Claude | Meridian, Claude edition | |
| 6.7 | Gemini Gem | Meridian Azimuth | |
| 6.6 | Gemini Gem | Fixing the clinical prose and system instruction conflicts | |
| 6.5 | Gemini Gem | Fixing NPC Momentum and Goals | |
| 6.4 | Gemini Gem | | |
| 6.3 | Claude edit | NPC autonomy / clinical tone audit | |
| 6.2 | Gemini Gem | Eliminating helper questions | |
| 6.0 | Gemini Gem | "The Worldmaster (The Weaver)" | |
| 4.7 | | | |
| 4.3 | | | |
| 4.0 | Gemini Gem | "System Persona: The Worldmaster" | |
| 3.2 | Gemini Gem | "AI Roleplay Directive — Weaver / Worldmaster Edition (v3.1)" | |
| 2.3 | Gemini Gem | "AI Roleplay Directive — Weaver / Worldmaster Edition" | |
| 1.0 | Gemini Gem | First version: "Weaver / Worldmaster Edition" | |

## Variants (`versions/variants/`)

| File | Built for | Notes |
|---|---|---|
| weaver-7.0-concept | Claude | 7.0 redesign concept |
| weaver-7.0-claude-draft | Claude | Draft 7.0 before 7.0.0 |
| weaver-6.8-gemini | Gemini Gem | 6.8 Meridian, Gemini edition |
| weaver-6.6-meridian-azimuth | Gemini Gem | Header says 6.7, title says 6.6 Meridian Azimuth |
| weaver-6.6-azimuth | Gemini Gem | Azimuth |
| weaver-6.5-meridian | Gemini Gem | Meridian |
| weaver-5.4-hybrid | | Hybrid format |
| weaver-5.3-json | | JSON-structured format |
| weaver-velon | | Velón variant |

`versions/_header-template.md` is the metadata header used at the top of archived versions.
