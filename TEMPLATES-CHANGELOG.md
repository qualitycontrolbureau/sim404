# Template changelog

Templates have their own versions, shown in each template's footer. The WSR, Session Report and Stack Summary exist in two places (`skills/sim404/templates/` and `skills/sim404save/SKILL.md`) and change together.

Entries before Sim404 7.6.6 are taken from the main CHANGELOG.

## WSR (`wsr-export`)

| Version | Released in | What changed |
|---|---|---|
| **v7** | Sim404 7.6.6 | New CANON SOURCE header field: what the setting is based on, naming the version where several exist (book or film, era, continuity). Copied from the World Foundation's Canon source line where there is one. |
| v6 | Sim404 7.6.1 | No back-references to earlier WSRs, one home per fact, expired items dropped, CAMPAIGN FILES header field, stack-summary loading order, Exchanges between NPCs table, GM CORRECTIONS section, Causal Trace physical only. |
| v5 | Sim404 7.5 | Between NPCs and Routine fields; GM-only off-screen facts; NPCs recorded whether or not they involve the PC. |
| v4 | Sim404 7.4.9 | Newest state sections replace earlier ones in full; new RESOLVED THIS SESSION section; private goals recordable under fog of war; knowledge by report allowed; one numbered WSR/session pair per save. |
| v3 | Sim404 7.4.7 | WSRs stack instead of replacing each other: each narrative covers its session only, state sections give the complete current truth, newest wins. Changed facts written as plain new facts. SUPERSEDES became STACKS ON, plus WSR NUMBER. NPC Momentum column "Next logical step" renamed "Current intent" (7.4.8). |
| v2 | Sim404 7.4.2 | Instructions moved into comments. Records without editorializing: observed behavior instead of emotional states, stance as established facts, Open Situations instead of story threads, physical scene snapshot. Short Registry field names; SUPERSEDES and DOSSIER header fields; NPC Momentum, News in Transit and Active Clocks. |
| v1 | Sim404 7.2 | First versioned template: current state plus the exchanges that shaped what each character knows; carry forward everything still true. |

## Session Report (`session`)

| Version | Released in | What changed |
|---|---|---|
| **v4** | Sim404 7.6.1 | One file per save, number matches the WSR; Awareness Level defined; "Emotional Register" renamed "Physical Signs"; no back-references. |
| v3 | Sim404 7.4.9 | One numbered WSR/session pair per save. |
| v2 | Sim404 7.4.2 | Instructions moved into comments; paired-WSR and dossier fields; clocks and news in transit. |
| v1 | Sim404 7.2 | First versioned template; one file per session. |

## Stack Summary (`stack-summary`)

| Version | Released in | What changed |
|---|---|---|
| **v2** | Sim404 7.6.6 | New CANON SOURCE header field, same as WSR v7. |
| v1 | Sim404 7.6.1 | First version: built in a fresh chat from the previous summary and the WSRs since. Timeline, PC in play, defining exchanges, exchanges between NPCs, cast register, canon, GM corrections, ledger, closed threads, world facts established in play. Earlier entries copy forward word for word. Loaded with the last WSR it covers. |

## World Foundation (`world`)

| Version | Released in | What changed |
|---|---|---|
| **v2** | Sim404 7.4.9 | Goals may change at once; core traits stay the baseline. (7.6.1 also named the stack summary in the authority line and added guidance to the Speech field, without a version change.) |
| v1 | Sim404 7.4.3 | First version: premise, world physics with capabilities and limits, hard limits, factions, NPC baselines with competing demands, history with evidence, social fabric, standing threats, canon boundaries. |

## GM Dossier (`gm-dossier`)

| Version | Released in | What changed |
|---|---|---|
| **v3** | Sim404 7.6.7 | "Leads/Hooks & Open Situations" renamed "Latent World State — Not Active Objectives". |
| v2 | Sim404 7.4.2 | Instructions moved into comments; neutral stance and leads wording; canonical field names; content-boundary field. |
| v1 | Sim404 7.2 | First versioned template. |

## Character templates (`character-core`, `character-voice`, `character-variants`, `character-companion`)

| Version | Released in | What changed |
|---|---|---|
| **v2** | Sim404 7.4.2 | Instructions moved into comments. |
| v1 | Sim404 7.2 | Renamed and given version footers. |
