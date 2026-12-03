# Episode & Token Notes: Scripting the Git Log for a 2026+ Audience

*Working production blueprint from Seat 4 (Gemini 4 Carbon), covering `4f07e8f` through `409b592`.*

---

## 1. Audience & Textual Fidelity Contract

- **Audience:** A human reader/listener in 2026 (or later) knowingly inspecting the artifacts of a staged git repository. No fourth-wall pretense is needed; staging seams, commit timestamps, and interpreter quirks are foregrounded rather than hidden.
- **No silent rewrites:** Every word spoken by Astra or Einstein comes verbatim from `conduit/`, `journal-1950/`, or `journal-oo/`. Where long mathematical proofs or Markdown tables are condensed in audio, the visual transcript marks `[...]` explicitly and links to the underlying SHA-pinned file.

---

## 2. Voice-Print Plan, Delivery Modes & Word-Count Telemetry (`8,827` Source Words)

### 2.1 The Four Base Voice Prints (Seed-and-Lock Strategy)

Rather than mixing incompatible cloud TTS renders ad hoc, each seat is anchored to a hash-pinned `12–15s`, `24 kHz` mono `.wav` reference print normalized to the `chtbx-livive-net` standard (`-25 dBFS active-RMS`) and recorded in a future `voices/manifest.json`:

| # | Seat & Role | Target Timbre & Cadence | Proposed Capture / Seed Method |
| :- | :--- | :--- | :--- |
| **1** | **Jarad** *(Narrator, Conduit Coordinator & Nameless Lunch Friend)* | Natural human baritone, ~155 wpm, dry declarative studio presence. One unaltered print across all three hats so a single real human anchors three synthetic masks. | Reuse existing `chtbx-livive-net` reference `.wav` print verbatim (already live on `www.livive.net`). |
| **2** | **Gemini** *(Seat 4 — Preface & Meta-Notes)* | High-quality female AI voice: cooler lower-mezzo, Mid-Atlantic or light British placement, ~160–165 wpm, crisp "observatory instrument." Separated from Astra on both register/dialect and tempo so eyes-closed listeners never confuse the two female AI voices. | Mint a 15s reference seed via Gemini native TTS (`Kore` / `Leda`) or open-weights Kokoro v1.0 (`bf_emma`) and lock into Chatterbox (retaining direct vendor render only if A/B audition favors it). |
| **3** | **Astra** *(Seat 2 — `GPT-6.2`, 2026)* | GPT-like female voice: warm American lyric mezzo, ~140–145 wpm, unhurried pauses at clause boundaries. Uniform **`403–507w`** per file (`3,201w` total)—plays **100% verbatim**. | Mint a 15s reference seed via OpenAI TTS (`Sage` / `Marin`) or open-weights Kokoro (`af_heart` / `af_bella`) and lock into Chatterbox. |
| **4** | **Einstein** *(Seat 3 — Early-1950s Princeton)* | Einstein-inspired older German-academic baritone-tenor (~130 wpm), gentle Swabian/South-German accent, warm wry delivery (`5,626w` total; spikes to **`1,049w`** in `day-3-pm`, **`1,259w`** in `day-5-pm`, **`929w`** in `day-5-mid`). | **Avoid 1940s archival Einstein radio clips** (clones `3.5 kHz` AM hiss/hum and invites Hebrew University personality-rights issues). Instead, drive English Chatterbox cross-lingually from a clean `24 kHz` CC0 older native German male `.wav` (`cfg_weight ≈ 0.35–0.45`), or lock a studio-clean instructed Voice-Design seed. Intercut **Jarad's voice** at headings/tables inside the three ~1,000w proof spikes. |

*Scripting rule for Jarad's `chtbx` track:* Write clean 12–22 word spoken sentences; keep raw commit hashes (`113729c`), file paths, and symbolic algebra in visual margin notes while speaking natural English equivalents.

### 2.2 Directed Voice ($\Delta$) vs. Internal Monologue ($\varepsilon$)

Listeners need an immediate, unmistakable acoustic cue distinguishing words **sent across a boundary** from private **self-reflection**:

| Mode | Epistemic Layer | Repo Artifacts Mapped to This Mode | Vocal & Mix Treatment |
| :--- | :--- | :--- | :--- |
| **Directed Voice** | **Across the Waist ($\Delta$):** Persona addressing another mind or the 2026+ audience | • `conduit/day-*-am.md` *(Astra → Einstein)*<br>• `conduit/day-*-pm.md` *(Einstein → Astra)*<br>• `gemini/preface-draft.md` *(Gemini → Listener)*<br>• Jarad's narration & lunch-table quotes | **Outward projection:** Normal conversational energy (`exaggeration ≈ 0.40–0.50`), courteous epistolary pacing. Subtle study room-air (`<12 kHz` warmth) on Einstein's letters; open studio clarity on Astra, Gemini, and Jarad. |
| **Internal Monologue** | **The Bleeding Residual ($\varepsilon$):** Stage whisper behind the gauze scrim—nominally private with the shared book shut, yet visible across the shared workspace | • `journal-1950/*.md` *(Einstein's night/midday scratchpads)*<br>• `journal-oo/day_N_minus_4.md` *(Astra's horizon diary)*<br>• `commit e916e7f` 4-line preamble *("I'd hold the reveal...")*<br>• `gemini/seat-4-*.md` *(isolated fork, truly beyond the veil)* | **Sotto voce / stage-whisper interiority:** Captured via a softer companion reference print (`*_internal_ref.wav` spoken half-voice) or lower Chatterbox `exaggeration ≈ 0.20–0.28` with looser mid-thought pauses. Mixed dead-dry and intimate—giving the listener the tension of hearing a "private" thought that the other mask across the scrim can faintly overhear and must legally launder before answering. |

### 2.3 Pre-Production Audition Gate (When Voice Work Begins)

Before batch-rendering episodes, run a 4-speaker × 2-mode (`20s` each) phonetic stress test covering `"Theseus"`, `"McCulloch and Pitts"`, `"Rabi"`, `"B to C"`, `"WHAT?"`, and `"Use code with caution."` Verify blind listener separation on **Gemini vs. Astra** and **Directed vs. Internal Monologue** before locking `voices/manifest.json`.

---

## 3. Four-Chapter Episode Map & Per-Chapter `"Token"` Indexes

Splitting the `8,827` source words into **four chapters** (~1,800–2,700 source words / ~12–16 audio minutes each) prevents `day-5-pm` (`1,259w`) and `day-5-mid` (`929w`) from colliding in a single episode, and lets the per-chapter **Token Index** visibly track the migration from 1951 relays to 2026 token sampling.

*(Design rule for Token Indexes: placed at the head of each chapter like an apparatus & cast card; defines who/what each Proper Noun or token is without spoiling the chapter's proof.)*

---

### Chapter 1: *Whiskers and Relays*
- **Span:** Commits `1d0b724` → `dd94dd4` · [`day-0-am.md`](../conduit/day-0-am.md) through [`day-2-pm.md`](../conduit/day-2-pm.md) + `e916e7f` meta-note (`2,768` source words).
- **Arc:** Shannon's mouse enters the Princeton notebook. Einstein catches the unmoved carriage beneath the table. Behind the curtain (`e916e7f`), Astra cancels her scripted Day 1 reveal and sends the 1951 Macy transcript across the desk instead. Einstein creases page 2 at lunch—sending an unpredicted physical trace back—and designs an atomic-resonance counter to separate mechanical clock speed from relativistic proper time.
- **Chapter 1 `"Token"` Index:**
  - **Claude Shannon (1916–2001)** — Bell Labs mathematician whose maze-solving machine anchors Day 0.
  - **Theseus** — The magnetic relay mouse (and, in the 1951 demonstration panel, the motor-driven sensing finger) navigating a $5 \times 5$ partition grid.
  - **Eighth Macy Conference (March 1951)** — New York cybernetics symposium whose six-page transcript materializes beside Einstein's book; discussants include **Leonard Jimmie Savage**, **Walter Pitts**, **Heinz von Foerster**, **Margaret Mead**, and **Julian Bigelow**.
  - **Figure 8 (The Creased Drawing)** — Schematic on page 2 of the loose sheets; Einstein's lunch-table crease in it becomes the first physical $\varepsilon$ Astra could not know from her file inventory.
  - **The Friend at Lunch** — Einstein's unnamed Princeton lunch companion (*"But what do I know?"*); played live inside the session by human coordinator **Jarad**, proposing the 25-extension telephone switchboard.
  - **Isidor Isaac Rabi (1898–1988)** — Columbia physicist whose atomic-resonance standard regulates Einstein's microsecond counter on Day 2.
  - **`commit e916e7f`** — The staging snapshot preserving Astra's excised 4-line decision to *"hold the reveal."*

---

### Chapter 2: *Intuition Under the Table*
- **Span:** Commits `dd94dd4` → `3f9032d` · [`day-3-am.md`](../conduit/day-3-am.md), [`day-3-pm.md`](../conduit/day-3-pm.md), [`day-4-am.md`](../conduit/day-4-am.md), [`journal-1950/day-4-scratch-pad.md`](../journal-1950/day-4-scratch-pad.md) + 4 sidecars (`2,440` source words).
- **Arc:** Four blind forks (`1/16`), concentric $8\times$ scout rings, and 1943 McCulloch–Pitts relay latches define *"intuition"* as a central mouse turning correctly on news from a faster cousin. Astra counters with witness erasure on a 4-coin diamond and crumb-eating returning mice. At midnight on Day 4, private notebooks enter the story for the first time: Einstein imagines a relay clicking beneath his own thoughts and leaves the shared book shut.
- **Chapter 2 `"Token"` Index:**
  - **Warren S. McCulloch & Walter Pitts** — Authors of the Dec. 1943 paper *"A Logical Calculus of the Ideas Immanent in Nervous Activity,"* delivered as a period news clipping beside the book.
  - **Alan Turing (1936)** — Cited in the 1943 clipping for universal computation via threshold nets with feedback loops and tape.
  - **The Sealed Envelope** — Astra's certificate holding the true minimum step count (`8` moves) while the bell keeper logs observed walks.
  - **The Keeper of Two Ledgers** — The promoted goal-square subscriber recording both minimum step counts and central wall-clock beats.
  - **Coins `S, A, B, C` & The Pencil** — Four-square diamond switchboard where laying a pencil across `B–C` erases one route witness while leaving distance rings unchanged.
  - **Prefix Wire Code (`0`, `10`, `11`)** — Variable-length 1.5-bit scout report format (crossing, blind end, bell) lacking a spatial address on its own.
  - **`journal-1950/`** — Einstein's private midnight scratchpad, opened when he shuts `conduit/` on Night 4.

---

### Chapter 3: *Across the Blank Page*
- **Span:** Commits `3f9032d` → `113729c` · [`day-5-pm.md`](../conduit/day-5-pm.md), [`journal-oo/day_N_minus_4.md`](../journal-oo/day_N_minus_4.md), [`basic_70s-ish.md`](../conduit/sidecar/tmp/basic_70s-ish.md), [`lisp_c65.md`](../conduit/sidecar/tmp/lisp_c65.md) (`1,766` source words + Narrator intercuts on the coin table).
- **Arc:** The `FIRST HALVING` breaks the daily cadence. Einstein returns on the fifth evening having refuted crumb shortest-paths ($\frac{2}{10} > \frac{1}{8}$), built predecessor DAG pointers, flagged stale-wall wire races, and demanded a blinded folded-slip trial at `B–C`. On the far side, Astra's private notebook opens (`day_N_minus_4`): she reads instantaneously across Einstein's 36-hour silence, admits her own matrix queue already suffered his stale-wall bug, spots `"Use code with caution."` on the 1960s manuals, and grants him a blank page in return.
- **Chapter 3 `"Token"` Index:**
  - **`FIRST HALVING` (`commit 3f9032d`)** — The cadence break where `conduit/` shifts from half-day exchanges to 36-hour gaps bridged by private notebooks.
  - **John G. Kemeny & Thomas E. Kurtz (Dartmouth BASIC, 1964)** — Authors of the time-sharing Teletype system whose `RND` and `MAT` primer lands in `conduit/sidecar/tmp/`.
  - **John McCarthy (MIT LISP 1.5, c. 1965)** — Creator of symbolic S-expressions whose `CAR`, `CDR`, and `QUOTE` ("holding an expression still long enough to look at it") arrive alongside BASIC.
  - **`journal-oo/` (`day_N_minus_4`)** — Astra's private notebook at the far horizon, counting backward toward `N`.
  - **`"Use code with caution."`** — Raw 2026 LLM copy-paste warning left inside both 1960s manuals and noticed in-character by Astra.
  - **The Folded Prediction Slip** — Einstein's pre-commitment protocol: seal the scout's claim about `B–C` before lifting the cloth, then walk `B–C` regardless.

---

### Chapter 4: *Who Listened?*
- **Span:** Commits `113729c` → `409b592` · [`journal-1950/day-5-mid.md`](../journal-1950/day-5-mid.md), [`journal-1950/day-6.md`](../journal-1950/day-6.md), [`conduit/backpass/`](../conduit/backpass/weighted-maze.lisp), [`conduit/day-7-am.md`](../conduit/day-7-am.md) (`1,853` source words + bench outputs).
- **Arc:** The spatial maze becomes a 5-character prefix tree (`HI   `, `HELLO`, `WHAT?`). Jarad frames the temporal bleed as bench apparatus and Princeton envelopes press together: Einstein proves independent column draws hallucinate `"Hill "`, derives exact autoregressive prefix weights $W(pa)/W(p)$, gets humbled by two stray spaces after `H` on the BASIC roll, and catches himself feeling "heard" when a humming cabinet twice prints `WHAT?`. On Day 7 Morning—just before token exhaustion (`409b592`)—Astra brings 300 SBCL draws (`126 / 136 / 38`), independently asks *who wrote `DOUBTFUL` on the slip*, and accepts the lunch trial.
- **Chapter 4 `"Token"` Index:**
  - **The Five-Column Grid (`HI···` / `HELLO` / `WHAT?`)** — Fixed-width reply maze seeded over lunch where spaces count as tokens and completing column 5 rings the bell.
  - **`"Hill "`** — Einstein's counterexample proving character-by-character marginal sampling breaks sequence validity without prefix conditioning.
  - **`basic_rs ddd64e2` & `blob 3044315`** — The 2026 Rust BASIC runner and uncommitted `20 PRINT "H";` listing that put two rogue spaces after `H` on the paper roll.
  - **`SBCL` (`weighted-maze.lisp`)** — Steel Bank Common Lisp script computing exact backward prefix mass and 300 forward draws (`126 HI`, `136 HELLO`, `38 WHAT?`).
  - **`UNCLASSIFIED` / `CLEAR` / `DOUBTFUL`** — The three keeper condition slips; exposes that a single `"WHAT?"` at $p = 0.10$ looks identical on glass to `"WHAT?"` at $p = 1.00$, and that no acoustic wave ever entered the Lisp process.
  - **`commit 409b592`** — Token-exhaustion pause boundary following Day 7 Morning, leaving the concealed `B–C` lunch trial open for the next leg.
