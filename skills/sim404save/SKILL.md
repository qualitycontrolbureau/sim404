---
name: sim404save
description: Generate Sim404 save files from the current chat — the World State Report (WSR, the handoff for the next GM) and/or the Session Report (the player's full record). Use when the user types /sim404save (optionally with wsr, session or both), or /save during a Sim404 session, or asks for a WSR or session notes from a Sim404 roleplay.
---

# SIM404 SAVE

Generates the save files for a Sim404 roleplay by reading back through the current chat and its context: the GM dossier, World Foundation, earlier WSRs, the latest Short Registry, and everything that happened in play.

## COMMANDS

| Command | Output |
|---|---|
| `/sim404save` | Ask first (see below), then generate what the user picks |
| `/sim404save wsr` | WSR only, no question |
| `/sim404save session` | Session Report only, no question |
| `/sim404save both` | Both files, WSR then Session Report, no question |

A plain `/save` in a Sim404 session means `/sim404save`.

**Ask first.** On `/sim404save` or `/save` with no choice given, generate nothing yet. Reply out of character with this question and wait for the answer:

> Which save do you want?
> 1. **WSR** — the handoff for the next GM. Lighter.
> 2. **Session Report** — your full record of the session. Uses the most tokens by far, because it is much more expansive.
> 3. **Both**
>
> If the chat is running long, save the WSR first: it is what keeps the campaign continuable.

No in-world time passes while asking. Then generate exactly what the user picked.

## WHAT EACH FILE IS

1. **WSR (World State Report)** — the handoff for the next GM: current world state, plus this session's exchanges that shaped what each character knows. WSRs stack: the next chat loads all of them in order. Each narrative covers only its own save; earlier narratives are history. The newest WSR's state sections replace all earlier ones in full: what it leaves out no longer holds, and anything that ended is listed under Resolved This Session. A changed fact is written as the new fact, never as a retraction list. Only what the next instance needs to continue. A working document, not a record.
2. **Session Report** — expansive account of what occurred. Player-facing notes, one per session; they stack across sessions. Never pasted to the GM.

## RULES

- **Never auto-generate.** Only the user triggers a save. Do not guess at conversation length or suggest saving because the chat seems long.
- **Source only from the conversation and its loaded files.** Record what was established in play. Never invent a fact, an NPC, an object, or a line of dialogue to fill a field.
- **Fill the templates below.** Output only the headings and filled fields: drop every HTML comment (`<!-- -->`) and any placeholder with nothing to fill. Keep the template footer.
- **Separate outputs.** When producing both, output them as two separate blocks (one file each). Never append the Session Report to the WSR.
- **Numbering.** Each save covers events since the previous save, even if that save was earlier in the same chat. The WSR and Session Report from the same save share one number (`wsr-NN`, `session-NN`). When only one is generated, it still takes that save's number, so a later companion file can be matched to it. Saved files are never rewritten.
- **Field names.** Use the Short Registry's field names exactly (Time Elapsed, Location, PC Vitals, Gear, NPC Positions, NPC Knowledge, Active Clocks, Leads/Hooks). Never rename a field between the two files.
- **Facts, not meaning.** No mood, theme, or story words. Never record the PC's inner state. NPC inner states only as observable behavior or something the NPC said.

---

## TEMPLATE 1: WSR EXPORT

````markdown
<!--
WORLD STATE REPORT (WSR) — instructions for the GM filling this in. Do not output any comment block like this one.

Recording rules (apply to every section):
- Record what happened and what is true. Do not interpret, summarize meaning, or describe what a moment was about.
- No mood, tone, theme, or story words. "She did not answer and left the room" — not "the conversation ended in tension."
- NPC inner states are recorded only as observable behavior or as something the NPC said. The PC's inner state is not recorded at all.
- GM-only simulation facts (private goals, off-screen actions and their outcomes) are recorded and marked GM-only; they are not character knowledge.
- Mark the source of every claim: observed, told by whom, or deduced from what. Unverified claims are labeled unverified.
- Field names match the Short Registry. Do not rename them.
- WSRs stack. The next GM loads every WSR in order, oldest first. Earlier WSRs supply history only.
- SESSION NARRATIVE covers only events since the previous save. Never retell or compress earlier sessions: their narratives remain in the earlier WSRs.
- Every other section states the complete current truth and replaces the same section in every earlier WSR in full. Carry forward everything still true, even if it did not come up. Anything left out no longer holds, so anything that ended goes in RESOLVED THIS SESSION.
- When a fact has changed, write the new fact as a plain current statement ("The guard knows the courier left."). Do not list retracted or false facts. Do not write "previously" or "no longer" unless the change itself is something a character can notice.
- Never refer back to an earlier WSR ("as in WSR-03", "unchanged from WSR-04", "all canon from WSR-02 stands"). Restate the fact, or, where a stack summary exists, point to it ("see stack summary: cast").
- Each fact has one home. Do not repeat it across sections: who knows it goes in NPC KNOWLEDGE, physical evidence in CAUSAL TRACE, what ended in RESOLVED THIS SESSION. No item appears in both LEADS/HOOKS and OPEN SITUATIONS.
- Drop what has expired: clocks that have passed or fired, news that has arrived, deadlines that are over. Anything that ended goes in RESOLVED THIS SESSION once, then is gone.
- Omit a section or row only when there is genuinely nothing to record. Never output an empty placeholder.
-->

**SYSTEM NOTE — WORLD STATE REPORT (WSR)**
Load this into a new chat running Sim404 with the latest stack summary (if there is one), every WSR after it in order, oldest first, and the files listed below. Earlier narratives are still valid history. For the current world state, use only this report: its state sections replace every earlier one. Fixed canon and the cast come from the stack summary. A GM correction overrides both. Treat every fact below as canon and resume from the current world state.

---

# [PC NAME / ALIAS] — [CAMPAIGN NAME]

**SCENE ID:** [CODE]
**WSR NUMBER:** [NN, e.g. 03]
**STACKS ON:** [Stack summary, then earlier WSR files after it in order, e.g. stack-01.md, wsr-06.md, wsr-07.md / none, first WSR]
**DOSSIER:** [Dossier file, e.g. dossier.md / none provided]
**CAMPAIGN FILES:** [Other files the next GM must load, e.g. world.md, premise.md / none]
**TIME ELAPSED:** [In-world day and time now; time since the previous WSR]

<!--
STACKS ON: list the latest stack summary, then every WSR after it that the next GM must also load, in order. Write "none, first WSR" for the first save.
CAMPAIGN FILES: setting or premise files the session ran with (World Foundation, premise, records). Name them; do not copy their contents.
DOSSIER: name the dossier the session ran with. If none was provided, write "none provided": the next GM then works from the WSRs and the opener alone, and must not invent PC details the WSRs do not contain.
-->

---

## SESSION NARRATIVE — This Session Only, Chronological With Dialogue Chain

<!--
A blind handoff: the next instance has no access to prior chat.
- This session only. Start where the previous WSR's Scene Resume ended.
- Chronological order with approximate timestamps or sequencing markers.
- Every key exchange must include: who spoke, what prompted it (what was said or done by another character that caused this line), who was present to hear it, and what conclusion the listener can or cannot draw from it.
- Do not summarize dialogue when the exact phrasing matters. If a word choice carries meaning (e.g. "stolen" vs. "taken"), log the exact word. Log exact words only where the wording changes what someone knows, believes or owes; otherwise record what was said in plain summary.
- Do not write "Mara provided key intelligence." Write "Mara said [X] to [Y] while [Z] was/wasn't in the room, in response to [Y] showing her [W]. [Y] understood it to mean [V] but has not confirmed this."
- If an NPC's action was caused by something the PC did, state the causal link explicitly. "The innkeeper baked ginger snaps" is incomplete. "The innkeeper baked ginger snaps because Mara asked him about the courier's food preferences — audibly, directly, not as subconscious suggestion (Mara's claim, confirmed by the innkeeper's behavior)" is complete.
- Mark whose perspective each piece of information comes from. "The magistrate took the courier" is Mara's claim. It is not verified. Say so.
-->

[Chronological narrative]

---

## LOCATION

**Location:** [Specific place within the larger setting]
**Conditions:** [Time of day, weather, light, noise, temperature]
<!-- Physical facts only. -->

---

## PC VITALS — [PC NAME]

- [Injury or condition — type, severity, location on body]
- [Hunger / thirst / fatigue / illness]
- [Physiological effects — fever, concussion symptoms, intoxication]

**Position:** [Where they are, posture, what they are physically doing]

<!-- Observable or physiological only. No emotions or thoughts (Law of Silence). -->

---

## GEAR

- **[Item]:** [Location, condition, who holds it if not the PC]

**Not on person:**
- **[Item]:** [Where it is]

<!-- Note anything damaged, missing, transferred, or changed since the previous WSR. -->

---

## NPC POSITIONS

**[NPC Name] / [Alias]:**
- **Position:** [Where they are now, or last known position and when]
- **Physical state:** [Injuries, condition, what they are carrying]
- **Last action:** [What they did last, or are in the middle of]
- **Observed behavior:** [What they visibly did or said that shows their state]
- **Stance toward PC:** [What they have done, said, promised, threatened, or owe]
- **Between NPCs:** [Established facts about their dealings with other NPCs: what was said, done, owed, or broken]
- **Routine:** [Schedule, duties, or habits that keep running when nothing interrupts them]

<!--
One block per NPC. Include every NPC with a routine, goal, or relationship still in motion, present or absent, whether or not it involves the PC.
Observed behavior: no labels ("angry", "warm", "watchful", "procedural"), only what was seen or heard. This session only; earlier behavior belongs in the narratives or the stack summary.
Stance toward PC: established facts only, as they stand now. Not a history of the relationship.
-->

---

## NPC MOMENTUM

| NPC | Active goals (highest priority first) | Current intent | Competing demands | Evidence |
|---|---|---|---|---|
| [Name] | 1. [Goal] 2. [Goal] | [Step they are on or about to take] | [Their life outside the PC: duties, schedule, people, obligations] | [What they said or did] |

<!--
Each NPC's active goals, so they continue rather than restart in the next chat.
Goals come from what the NPC has said or done, not from what would suit the scene.
Competing demands record what else pulls on them off-screen, and why a goal has stalled if it has.
Current intent: what the NPC is set on as of the save, taken when time and opportunity allow, not on the first turn of the next session. It is not a script: new facts change the method (Adaptive Pursuit) or the goal (Goal Revision).
Goals may be private: decided in the simulation and never spoken. Record them anyway, with the fact that caused them in Evidence; the NPC never has to explain himself to make a goal recordable.
Fog of war: this table is GM-only. No character knows another's goals unless NPC KNOWLEDGE says so, and the PC learns them only through what the NPC visibly does. Never narrate or hint at a private goal.
Where an NPC's goal meets another NPC's, name both in Competing demands. Record off-screen steps taken this session and their outcome.
-->

---

## NPC KNOWLEDGE

| Information | Who knows | How learned | Who does not know |
|---|---|---|---|
| [Fact] | [Names] | [Observed / told by X / overheard / deduced from Y] | [Names] |

**Suspicions and unverified claims:**
- **[Character]:** [Suspects X, based on Y / was told X by Y; unverified]

**Hard constraints:**
- [Character] does NOT know [X].

**Information nobody has shared:**
- [Fact no character has told any other character]
- [What was not said, where its absence is a fact others can notice]

<!--
The only place knowledge is recorded. "How learned" is mandatory: a character acts only on what they observed, deduced from evidence, or received by report. Never on what they had no way to learn.
Hard constraints: the character cannot act on it until they learn it in-world.
Information nobody has shared: prevents the GM from distributing knowledge that has never been spoken aloud.
-->

**Exchanges between NPCs:**

| When | Who told whom | What was said (the version given) | What was left out or changed | PC heard? |
|---|---|---|---|---|
| [Time] | [Speaker → listener] | [The account the listener received] | [What the speaker withheld, softened or got wrong] | [Yes / partly / no] |

<!-- Conversations between NPCs, on- or off-screen, including what the GM simulated out of the PC's sight. Record the version each listener received; it may differ from the truth and from what another NPC was told. Off-screen exchanges are GM-only: no character outside the exchange knows them, and they are never narrated or hinted at to the PC. -->

---

## NEWS IN TRANSIT

| Event | Who will learn it | How it travels | Earliest arrival |
|---|---|---|---|
| [What happened] | [NPC / faction] | [Radio, runner, witness, missed check-in] | [In-world time or condition] |

<!-- Information Latency: information on its way to someone who does not have it yet. Off-screen NPCs and factions do not react until it arrives. -->

---

## ACTIVE CLOCKS

- **[Clock name]:** [Filled] / [Total] — fills when [condition]. When full: [what happens]. Source: [what established it]

---

## LEADS/HOOKS

- **[Lead]:** Known: [facts]. Unknown: [facts]. Known to: [who].

<!-- Open questions and known leads, as facts. Do not suggest what should happen next. -->

---

## OPEN SITUATIONS

- **[Situation]:** [What happened, when, who was involved, where it stands]

<!-- Unresolved facts that carry over: an argument that stopped without an answer, a promise not yet kept, a question asked and not answered. Do not assign meaning or predict a resolution. -->

---

## RESOLVED THIS SESSION

- **[Clock / goal / situation / lead]:** [How it ended, when, and the fact that ended it]

<!-- Everything that held in the previous WSR and ended this session: a clock filled or cleared, a goal completed or dropped, a situation settled, a lead closed. Real endings in play, not corrections. Do not list it in the current-state sections. -->

---

## CAUSAL TRACE

**Physical:**
- [Object, mark, injury, record — where it is and what it shows]

<!-- Physical evidence that something happened. Who said or heard what belongs in NPC KNOWLEDGE, not here. -->

---

## ESTABLISHED CANON

- [Fact]
- [Object: exact location]
- [Layout / geography detail]

<!--
Physical and world facts that must survive the handoff: object locations, geography, details that were true before this scene and remain true.
Examples: "Cellar lock combination: 4-1-9. Unchanged for three years." / "The ballet slippers remain where she left them."
-->

---

## GM CORRECTIONS

- **[What was rendered wrong]:** [What is actually canon]. [When it was corrected]

<!-- Errors in play that the user or GM corrected: wrong day, wrong name, an injury that should not have happened, a misnumbered location. Carry every correction forward until a stack summary absorbs it. Corrections override anything else in the stack. -->

---

## SCENE RESUME

**Snapshot:** [Who is where, what is moving, what can be seen and heard]
**Last action:** [The final action before the save, and by whom]

*The next move belongs to [PC NAME / NPC NAME].*

<!-- Physical facts at the moment of saving. No mood. -->

---

*Template: wsr-export v6 · Sim404 7.6*
````

---

## TEMPLATE 2: SESSION REPORT

````markdown
<!--
SESSION REPORT — instructions. Do not output any comment block like this one.

One file per /save, numbered, saved as Campaigns/[CAMPAIGN]/session-[NN].md alongside wsr-[NN].md from the same /save. Covers events since the previous save, even when two saves fall in one chat.
Sessions stack: keep every one. Together they are the campaign record. Never paste them to the GM.
Unlike the WSR, this is the full record: include everything that happened, including what the GM must not know.
The Classified Incident Log in core.md is for landmark events only. Everything else lives here.
- Record events, not meaning. No mood, theme, or story words in SUMMARY.
- Field names match the Short Registry and the WSR.
- Never refer back to an earlier report ("as in session-03", "unchanged from session-04"). Restate the fact.
- Omit a section only when there is genuinely nothing to record. Never output an empty placeholder.
-->

# [CHARACTER NAME] — [CAMPAIGN NAME] — Session [NN]

> **File Type:** Session Report — one file per /save
> **Paired WSR:** [wsr-NN.md from the same /save; NN matches this report's number]
> **Dossier:** [Dossier file / none provided]
> **Do Not Edit:** Once the next session starts
> **Feeds Into:** dossier.md (Scene Entry Conditions only)
> **Last Updated:** [DATE]

---

## SESSION [NN]

**CLASSIFICATION:** [Open / Restricted / Air-Gapped]
**Location:** [Where the scene opens]
**Time Elapsed:** [In-world time covered]

---

**SUBJECTS INVOLVED**

| Name | Status | Awareness Level |
|---|---|---|
| | | |

<!-- Awareness Level: how much of this session's key events the character knows. Full (present or fully told), Partial (heard part, or a version of it), None. -->

---

**SUMMARY**

[Chronological events]

<!-- What happened. Chronological. No interpretation — just events. -->

---

**PLAYER ACTIONS**

[What the PC did]

<!-- What you did, chose, or initiated. Separate from what the GM ran. -->

---

**NPC BEHAVIOR — NOTABLE**

[NPC actions]

<!-- NPC actions worth flagging for continuity: unexpected moves, reveals, changes in stance, goals advanced or stalled. -->

---

**KNOWLEDGE GAINED**

| Information | Source | Verified / Unverified |
|---|---|---|
| | | |

<!-- What your character now knows that they didn't before. Fog of war updates. -->

---

**KNOWLEDGE RESTRICTION LOG**

| Character | Believes | Reality |
|---|---|---|
| | | |

<!-- What other characters know, don't know, or believe incorrectly. Continuity protection. -->

---

**ACTIVE CLOCKS & NEWS IN TRANSIT**

- **[Clock or news]:** [State at end of session]

<!-- Clocks that moved this session, and news still travelling toward someone who does not have it yet. -->

---

**OPEN SITUATIONS & LEADS/HOOKS**

- [ ]
- [ ]

<!-- Unresolved situations, leads, and unanswered questions. Carry forward. -->

---

**REROLL / CUT LOG**

| What | Why |
|---|---|
| | |

<!-- What got rolled back, rewritten, or rejected this session and why. Brief. -->

---

**CURRENT STATUS — END OF SESSION**

- **Location:**
- **PC Vitals:**
- **Gear changes:**
- **Physical Signs:** <!-- physical symptoms only — no emotion labels -->

---

**ESCALATION FLAGS**

[Moments the GM pushed beyond established parameters]

<!-- Log it even if unresolved. -->

---

**LINES WORTH KEEPING**

[Lines]

<!-- Any phrase, image, or beat too good to lose even if cut. Copy to a running lines-worth-keeping file in your notes. -->

---

*Template: session v4 · Sim404 7.6*
````
