# Corpus Synthesis: 90 Public Repositories (through 2026-12-06)

## About This Document

This is the single-source-of-truth synthesis of Jarad Peckenpaugh's public GitHub corpus. It combines two frozen snapshots:

- **`corpus_nov_30.md`** — baseline, 80 repositories, as of **2026-11-30 13:22:43 -0500**.
- **`corpus_dec_06.md`** — delta, 10 new/unindexed repositories and 5 updated repositories, window **2026-11-30T18:22:43Z → 2026-12-06T20:02:19Z**.

Those two files remain the immutable historical record. This file supersedes them for *current* truth and should be the one updated going forward. Repository IDs are stable: #01–#80 keep their original numbers, #81–#90 are the delta additions.

Cast and provenance:

- **Jarad Peckenpaugh** — the human who built the corpus; referred to in the third person.
- **Gemini** — produced the original draft of the baseline overview.
- **DeepSeek** — reviewed and revised the baseline; researched, synthesized, and wrote the 2026-12-06 delta and this merge.
- **Three parallel research tracks** (2026-12-06) — one each for new projects, indexed-repo updates, and telemetry/surfaces; all used the authenticated `gh` CLI and left raw evidence in the delta work directory.

All timestamps are normalized to UTC. "Created" is GitHub's repository creation date; "indexed" is when it entered this corpus.

---

## The Central Arc in One Sentence

Across **90 public repositories** (89 created between 2025-09-29 and 2026-12-06, including 50 repository-level custom domains and 63 distinct `*.livive.net` hostnames configured at the Pages level), Jarad's work is not a collection of disconnected side projects — it is a single, continuous empirical investigation into **where stochastic neural models belong** (offline at build time, or at the outer I/O edge) and **where deterministic, inspectable state machines must take over** (at the runtime core, executing 100% client-side in the browser).

The 2026-12-06 delta does not break that arc. It consolidates it: the no_std/WEFT-LOOM line now mounts its own earlier repositories as submodules, and the governance discipline has started externalizing into running services.

---

## 1. Portfolio Telemetry

| Metric | Current Value | Notes |
|---|---|---|
| Total public repositories | **90** (87 original + 3 forks) | Pre-agentic baseline `dwarf` (2024-09-11), then 89 repos created 2025-09-29 → 2026-12-06. Forks: `dwarf`, `tiny-rs-livive-net`, `arm-js`. |
| Repos created in the delta window | **8** | #81–#88, 2026-12-02 → 2026-12-06. |
| Older repos newly indexed | **2** | #89 `seekdepth-game` (created 2025-12-22) and #90 `lumentera` (created 2026-05-15), both revived 2026-12-02. |
| Indexed repos updated in window | **5** | #06, #49, #53, #74, #78. |
| GitHub Pages deployments | **70** | Up from 63 at the baseline. |
| Repository CNAME files | **50** | 48 `*.livive.net` + `seekdepth.org` + `seekdepth.net`; up from 44. |
| Distinct livive hostnames | **63** via Pages config / **48** via CNAME file | The 15-host gap is Pages-level configuration, mostly predating the baseline; only 7 are new work. |
| New custom domains in window | **7** | cupcake, theseus, tool-ops, lodolite, llw, sd, lum. |
| Models & harnesses audited | 15+ | Gemini CLI, OpenCode (cot / doc / code / serve), Claude Code, Codex; DeepSeek R1 / V4 Flash / V4.1-Flash, GPT-4 / GPT-5 / o3 / GPT-5.5 / GPT-6.1-Sol / GPT-6.2-Astra, Fable 5.2, Opus 5.5, Gemini 2.5 Pro / 3.5 Extended Thinking / 4 Neon / 4 Carbon, Llama 3.2 / 4 Scout, Gemma 2 / 4, Qwen 2.5, SmolLM2, Kokoro v1.0, Supertonic 3, Chatterbox. |
| Runtime compression trajectory | 143 MB → < 200 KiB | Pygbag/Pyodide Python-in-WASM (63–143 MB) down to zero-dependency `#![no_std]` Rust/WASM (157–600 KiB in wasm-fb; 1,939 B ONNX in trot; 380 KB DOS transformer in tiny-rs; 57.4 KiB guest in lumentera; ~279 KiB Wasm in llw). |
| Repo renames / archives | **0** | All 80 baseline names still exist. |

**Counting rule for domains.** A "CNAME domain" is a `CNAME` file at repo root. A "Pages domain" is the `.cname` reported by the Pages API. The baseline's count of 41 livive subdomains came from CNAME files; the current CNAME-file count is 48 (41 + 7 new). The Pages API additionally exposes 15 hostnames that were already configured but not counted, which is why a naive union reads 63. Both figures are reported here rather than picking the flattering one.

---

## 2. The Evolutionary Helix — Ceilings, Cross-Sections, and Reflections

Time in the corpus runs in one direction: Act I through Act VI, one frontier model succeeding the last. What recurs is not the calendar but the cross-section. Each era strikes a ceiling — context decay in 1M-token CLI agents, role collapse in multi-agent factories, static hosting on GitHub Pages, stochastic reviewers rubber-stamping plausible flaws, fragile third-party WASM wrappers — and that ceiling forces the next era to be built one layer higher. Read along the axis, the story is linear; read across it, the same problems return at greater capability. The shape is a helix, not a circle.

Three properties make the helix legible.

**Axis — every ceiling births the next era.** The constitutions of Act I answer context decay; sm3's SQLite state machine answers role collapse; the zero-backend migration of Act III answers hosting limits; 31_cde answers the verification crisis; the from-scratch `#![no_std]` Rust of Act V answers wrapper fragility; WEFT and LOOM answer the need to run many of those substrates at once. The December consolidation answers a subtler ceiling: **substrate fragmentation** — twenty small no_std repos need a shared way to describe, mount, and verify one another.

**Cross-section — recurring motifs.** The same domains are re-solved each turn. Tic-Tac-Toe runs from vibe-tic-tac-toe ($0.15, static JS) through fast-ttt (curl/ASCII) and p2p-ttt (WebRTC + sql.js OPFS) to the park tiles of pp-livive-net. Minesweeper runs from a 9-checkpoint ONNX arcade through the no_std bitboard and Burnside collapse of mines-sm to the 488-voxel Godot shell of gm-livive-net, and now to the 3D cascade of seekdepth-game and the relay-maze lineage of theseus (which vendors mines-sm). Chess and Checkers run from chk's WebGPU banter through gemini-chess to the no_std Minimax and AutoPilot of wasm-fb. Governance runs from the gemini_bootstrap constitution through sm3, the open-code-workflows 9-stage line, the YODAYAT seatbelt, snap-cite's Touchstones, and the AGENTS.md orientation maps — and now through tool-ops (an executable tool-lifecycle control plane) and cm (a Merkle-sealed corpus factory).

**Reflections — the view from the tip.** The frontier agent standing at the latest point can look back down the axis and see its predecessors still legible in the layers beneath it, not as history but as structure. The corpus enacts this literally. wasm-fb mounts mines-sm, mines, gm, chk, and chs inside its Files app; tiny-rs runs TINY 2.1, "Written by Fable 5.2 and trained by Opus 5.5"; dgen's 1,404 Kokoro clips and rasp's phase-vocoder voices play inside pp-livive-net. In December this became a build-level property: **theseus vendors mines-sm / cc-livive-net / chtbx; llw vendors cp / lodolite / wasm-fb; arm-js vendors tiny-rs / lodolite / wasm-fb / jpeckenpaugh.github.io.** Later layers literally contain earlier ones.

**What the helix is not: a loop.** Nothing returns to an earlier state, Act VI does not restart Act I, and no era re-runs its predecessor. The resemblance between turns is procedural — the same motif re-solved with a better substrate — never a cycle in time. The December revival of three dormant repos is re-entry into earlier *layers*, not a return to earlier *states*: the dormant code is brought forward onto the current substrate.

---

## 3. Six Chronological Acts

### Act I — CLI Constitutions, Closed Worlds & Context Guardrails (Sep 2025 – Jun 2026 · Repos #02–#11)

Three instincts established and never abandoned:

- **Prefer small, inspectable rules over opaque neural rewrites** (`02_nexttext`, Sep 2025): deterministic longest-first regex + lexicons, zero runtime dependencies, and a `flag_only=True` human-review marker (`[[nexttext:review ...]]`) rather than trusting an LLM to rewrite text silently.
- **Wrap CLI agents in explicit constitutions** (`03_gemini_bootstrap`, Oct 2025): diagnoses five failure modes of 1M-context CLI agents — Context Decay ("Amnesia"), Role Drift ("Overzealous Helper"), State Desync, Operational Instability, Directive Sprawl — and counters them with Snapshot/Undo, Git session logs, and adversarial self-review directives (*vet*, *arg*).
- **Shape execution substrates and external APIs for bounded context** (#04–#11): `04_ai_chat_distil_01` enforces SavedModel↔LiteRT (int8/int16) parity on closed-vocabulary speech; `05_lokarta` locks UI output to a non-scrolling 100×30 grid decoupled from JSON content packs; `08_apertiasm-en-es` compiles C++ Apertium to Emscripten WASM with a zero-mismatch TSV gate; `09_EuchreGame` foreshadows wasm-fb by six months with a deterministic in-browser Euchre engine, a God-View vs. Masked Player JSON inspector, WebLLM Gemma, and gold JSONL trajectories; `11_roblox-api-database` pins a >4 MB engine API dump in Git while banning agents from reading it directly, forcing zero-dependency Python CLI queries.

### Act II — Recursive State Machines, Mythic Namespaces & Software Factories (Jul – Aug 2026 · Repos #12–#20)

Multi-agent software orchestration pushed to its structural limit:

- **Philosophical and mechanical fulcrum** (`12_seekdepth.org`, `13_sm3` / seekdepth.net, Jul 4–6): seekdepth.org traces the shift from coding to curating, introduces mode-1 (immersed role) vs. mode-2 (detached meta-awareness / Guanjia), and establishes the Moon-in-Water Policy + four lenses (Useful Falsity, Pragmatism, Aparigraha, Map ≠ Territory). sm3 implements a SQLite SDLC state machine (BACKLOG → … → SHIP) gated at every step by deterministic filesystem VERIFY + git commit with hard-reset rollback, and solves recursive role collapse by forking shared origin context into orthogonal archetypes (Swan/Saraswati spec, Fish/Matsya implementation, Tortoise/Kurma witness, Origin/Brahma human).
- **Scientific control variables and token telemetry** (#15–#19): Tic-Tac-Toe held constant to benchmark static JS (`16_vibe-tic-tac-toe`: $0.15, 33 mins, 99.7% cache-read ratio) against curl/ASCII/FastAPI (`15_fast-ttt`); multi-session token economics in `17_vibe-hindi-language-tutor` ($0.28 across 4 DeepSeek V4 Flash sessions).
- **Industrialized 9-stage factory** (`20_open-code-workflows`, `19_hebrew-language-tutor`, Aug 29): a 9-stage build, 10-stage enhancement, and 3-stage debug role pipeline, benchmarked against a single-pass POC, with the rule that simplifications must be documented, never silently hidden.

### Act III — Peak Factory Velocity & "Look Ma, No Backend!" (Sep 2 – Sep 8, 2026 · Repos #21–#29)

In one week, open-code-workflows stamped out full-stack apps (`22_company-hub` with RBAC + agent@localhost API agents; `23_executive-assistant`; `27_robot-motion-studio` scoring 85/86 PASS without fudging the failure). Then, Sep 6–8, static GitHub Pages hosting triggered a permanent architectural inversion — the backend moved inside the browser:

- `25_p2p-ttt` completes the Tic-Tac-Toe Trilogy with WebRTC RTCDataChannel (deflate-compressed SDP links / QR codes) + a Web Worker running WASM SQLite (sql.js) on OPFS.
- `26_vid-factory`, `28_threat-sweep`, `29_lokarta-v2` retrofit FastAPI apps with 100% browser-native primary runtimes (Web Worker authority + sql.js OPFS + client-side kokoro-js WebGPU TTS) while preserving the FastAPI backend at zero diff for parity testing.

### Act IV — The "Who Verifies the Verifier?" Watershed & Compiled Domain Expertise (Sep 9 – Oct 8, 2026 · Repos #30–#40)

After running 9- and 10-stage pipelines at peak scale, the wall documented in `31_cde`: stochastic reviewer agents were passing plausible but subtly flawed artifacts (silent successes). Stacking stochastic verifiers on stochastic builders only moved uncertainty in a circle. Within 11 days, both the AI architecture and the agent workflow pivoted:

- **Empirical concept bottlenecks** (`30_qsbc`, Sep 9): locked-down chain-of-thought agents (DeepSeek V4 Flash at temp 0.05, `"*": deny` + local Gemma 4) offline extract 11,666 atomic thoughts across C3PA privacy policies, cluster to 8,706 medoids, and show 83.8% singleton ablation (1,408 shared concepts) preserves +9.10 pts over text-only LR at −0.72 pt cost — while `exp4` candidly exposes the Phase 3 runtime wall (0.915 train → 0.098 test Recall@3).
- **Compiled Domain Expertise and YODAYAT.md** (`31_cde`, Sep 11): formalizes the 5-Tier Taxonomy (CDE → EKC → QSBA → DIS → QSBC): use frontier LLMs offline as compilers, strip the continuous weights (Aparigraha), ship a compact integer-only Domain Instruction Set with exact attribution and loud out-of-domain halts. Replaces autonomous stage-chaining with YODAYAT.md ("You Only Do As You Are Told — Vibe Coding with a Seatbelt"): User → Parent Lead → Isolated Sub-Agent, enforcing BOOTSTRAP → READ → PROBE → REPORT → WAIT → EXECUTE → VERIFY.
- **Deterministic corpus and browser parity rigor** (#32–#33, #37–#40): deterministic 3-tier span-to-sentence alignment with ambiguity quarantine; a dual-runtime FastAPI↔sql.js explorer verified by SHA-256 `builds.json`; a 1,939-byte `trot.onnx` executed by a dependency-free JS protobuf parser and verified within 1e-7 of Rust; bounded Coordinator/Author/Reviewer agents anchored to `fact-ledger.yaml` generating 21 PDFs for a 100% in-browser WebGPU RAG (564 KB Float32Array < 2 ms dot-product scan + 5 hot-swappable WebLLMs).

### Act V — Glass-Box Rust/WASM, Kinematics & Split-Compute (Oct 10 – Oct 28, 2026 · Repos #41–#68)

A 19-day burst (28 repositories) in which third-party browser wrappers (pygbag, Pyodide, onnxruntime-web) were audited (`52_wasm-livive-net`) and replaced with from-scratch `#![no_std]` Rust/WASM, orthogonal multi-lens projections, and offline-bake / static-edge pipelines:

- **Bare-metal no_std state machines for RL and search:** `46_mines-livive-net` (9 lockstep ONNX RL checkpoints) → `48_mines-sm` (pure `#![no_std]` u64-bitboard Minesweeper with SplitMix64, a `[f32; 64]` tensor/mask ABI, and exhaustive 1- and 2-bomb verification collapsed via Burnside's Lemma to 278 canonical geometries); `62_cc-livive-net` scales no_std Rust to the 4.32×10¹⁹-state 3×3×3 cube — Thistlethwaite (0.118 ms median) and Kociemba solvers in WASM, spec fixes recorded inline (Amendment D011), bit-reproducible builds across `/work` and `/alt` Docker paths; `66_gm-livive-net` is a 3D geode-claim Minesweeper in Godot 4.7.2 WebGL over a 488-voxel cube shell with dual manifold neighbor graphs and a 15-invariant AGENTS.md.
- **Glass-box from-scratch ML and orthogonal lenses:** `54_trot-livive-net` (pure Rust MLP trainer, no ndarray/burn/autodiff, ~200-line hand-rolled protobuf `.onnx` encoder); `55_ocr-livive-net` (Centroid, k-NN, Perceptron, and a 784→32→10 backprop MLP written from scratch, training live on 10k MNIST in a Web Worker); `56_fourcast-livive-net` and `51_yds-livive-net` project one underlying state across multiple paradigms (HOG+SVM vs CNN vs ResNet vs DINOv2/CLIP; Hint/Dialogue/Gloss + Supertonic 3 speaker-preserving TTS).
- **The CDE hourglass applied to human kinematics** (#58, #59, #64, #65): ASL-LEX 2.0 videos notarized into SHA-signed 480²/240² dyadic WebP stills in an ACID SQLite witness (`lexd.db`) with Frame 0 coronal lock; `58_rigd-livive-net` solves 100 ASL signs offline via bidirectional Hermite RL rollout (Δ ≤ 12°/frame) across 4 simultaneous 2D camera views; `59_ckpe-livive-net` ships 109 compiled DIS pose sequences into a zero-dependency Canvas SPA, with a self-retracting appendix that mathematically retracts front-view 3D depth claims.
- **Split-compute audio and anti-"vanity machine" governance:** `53_chtbx` (Jarad's cloned voice for www headers), `67_dgen` (1,404 Kokoro `.weba` clips across 8 languages baked in 4 Docker GHA shards), and `68_rasp` (Rust→WASM AudioWorklet formant-preserving phase vocoder) combine inside `61_pp` (Play Park) for zero-network NPC voice synthesis. `57_snap-cite` ships a Touchstone citation engine for Luau/Roblox (3 Green / 2 Yellow / 1 Red mined agent leans, zero LLM meta-validators); `63_mo-lab` is a 6-wave MLOps lifecycle reference separating data, concept, and performance drift; `47_snow-compliance-demo` and `50_snow-cuad` apply CUAD governance over 510 SEC contracts.

### Act VI — Entangled Hypervisors (WEFT & LOOM) & Frontier Rosetta Stones (Oct 29 – Dec 6, 2026 · Repos #69–#90)

The final era now extends through the December consolidation window.

**The hypervisor substrate (Oct 29 – Nov 30).** `69_wasm-fb-livive-net` / `70_app-livive-net` (WEFT & LOOM): born Oct 29 as a C11/Emscripten framebuffer PoC for NetSurf (17.8 MiB), inverted within 48 hours into a ~157–600 KiB `#![no_std]` Rust/WASM bare-metal appliance orchestrated by a multi-instance browser hypervisor, immutable build registry (v0.2.0 → v0.3.3), Checkers/Chess/Minesweeper + Minimax, SQLite/SSE Match Broker, Multi-Res Matrix, and AutoPilot causal trajectory engine — mounting earlier sibling repos inside its Files app. `78_tiny-rs-livive-net` ports TINY 2.1 (367K-parameter, 380 KB INT8 DOS floppy-disk Q&A transformer, "Written by Fable 5.2 and trained by Opus 5.5") to Rust + WASM.

**Act VI, continued — The Consolidation Week (Dec 1–6, 2026 · Repos #81–#90).** The delta's character:

- **Revival as much as invention.** `jpeckenpaugh.github.io` woke after 5.5 months and gained a playable Rust terminal port; `seekdepth-game` (idle ~1 year) and `lumentera` (idle ~6 months) were revived onto the current substrate. Three dormant codebases re-entered the same six days.
- **Mounting as architecture.** theseus, llw, and arm-js vendor earlier corpus repos as submodules. The "reflections" property became a build fact.
- **Governance externalized.** `82_tool-ops` turns register → evaluate → approve → invoke → drift → rollback into a running control plane; `84_cm` turns the seat hierarchy into a Merkle-sealed corpus factory.
- **Four genuinely new motifs** alongside the extensions: `85_lodolite` (cycle-accurate INT8 systolic NPU), `86_cp` (business-ops client portal / field-service manager), `83_tbb` (agent-to-agent correspondence / EKC narrow-waist theory), `90_lumentera` (four-world elemental platformer).
- **Verification style remains exact:** cycle tuples (lodolite), state-hash parity (lumentera, theseus), byte-identical WASM (lodolite), nested Merkle seals (cm), JUnit evidence (tool-ops), machine-readable eval status (arm-js).

No Act VII is declared. The window is continuous with Act VI. If a new act is forming, the evidence points to the **tooling/governance layer** rather than to a new game or model.

---

## 4. Four Unmistakable Architectural Signatures

### "Rosetta Stone" Control Variables

Jarad repeatedly holds a well-known domain constant so the architecture is the only moving variable:

- **Tic-Tac-Toe:** $0.15 static JS (vibe-tic-tac-toe) → pure curl/ASCII/FastAPI (fast-ttt) → serverless WebRTC + sql.js OPFS (p2p-ttt) → in-world park tiles (pp-livive-net).
- **Minesweeper:** 9-checkpoint ONNX RL arcade (mines-livive-net) → no_std bitboard + Burnside's Lemma (mines-sm) → 3D 488-voxel cube manifold (gm-livive-net) → 2P turn-based Wasm mailbox (wasm-fb) → 3D cascade (seekdepth-game) → Shannon relay maze (theseus).
- **Checkers & Chess:** WebGPU LLM banter + Godot 3D (chk / chs) → Gemini AI Studio (gemini-chess) → no_std Rust Minimax + AutoPilot multi-head cockpit (wasm-fb).
- **Same model, two runtimes:** TINY 2.1 under DOS/FreeDOS/v86 vs the Rust/WASM port, instrumented side by side (tiny-rs, Dec 2026); TINY 2.1 on a cycle-accurate systolic NPU vs a scalar CPU reference (lodolite, Dec 2026).

### Split-Compute Static Sovereignty

Heavy, stochastic, or GPU-bound work (qsbc probing, dgen synthesis, lexd/rigd ASL RL solving, aom sprite-atlas packing, lodolite cycle benchmarking) is quarantined offline or in CI, emitting hash-pinned static artifacts (`.wasm`, `.onnx`, `.weba`, sql.js snapshots) to zero-server GitHub Pages with graceful local fallbacks (Mode: Local). December adds `arm-js`'s Rust 9P `/v9fs` host share and llw's self-describing appliance contract as new split-compute boundaries.

### Evolution of Agentic Governance (Constitutions → Pipelines → Seatbelts → Grounding Maps → Running Services)

`gemini_bootstrap.md` (Oct '25) → sm3 SQLite + Swan/Fish/Tortoise (Jul '26) → open-code-workflows 9-stage assembly line (Aug '26) → cde/YODAYAT.md pre-mutation probing seatbelt (Sep '26) → snap-cite zero-LLM-adjudicator Touchstones (Oct '26) → gm & wasm-fb AGENTS.md orientation maps (Oct–Nov '26) → **tool-ops lifecycle control plane + cm Merkle-sealed seat hierarchy (Dec '26)**. The trajectory is from documents that describe governance to services that enforce it.

### Radical Epistemic Honesty ("No Vanity Machines")

Across all 90 repos, unachieved targets, minor test failures (85/86), extraction collapses (0.098 Recall@3), geometric overreaches (ckpe appendix), unimplemented paths (tool-ops 504/429, revocation, retries), known defects (arm-js KI list), and missing documentation (tbb has no README) are left visibly documented as scars rather than papered over.

---

## 5. Complete 90-Repository Index

**Notes.** IDs are stable and catalog-order, not strict chronology: #89–#90 are older repos back-filled on 2026-12-06. A domain marked **(Pages)** is configured at the Pages level without a repository CNAME file. A path like `lok.livive.net/<repo>/` means the project is served under the user-site host rather than its own subdomain. "Updated 2026-12" marks entries changed in the delta window.

| # | Created | Repository | Live Domain / Pages | Stack | One-Line Role in Corpus |
|---|---|---|---|---|---|
| 01 | 2024-09-11 | dwarf | (Fork) | Go / gRPC | Pre-agentic O(1) Redis/gRPC URL shortener baseline. |
| 02 | 2025-09-29 | nexttext | nexttext.livive.net (Pages) | Python / Pyodide | Deterministic regex/lexicon text debiasing with flag_only human gate. |
| 03 | 2025-10-05 | gemini_bootstrap | — | Markdown DSL | Persistent CLI agent constitution (*vet*, *arg*, Snapshot/Undo). |
| 04 | 2026-01-11 | ai_chat_distil_01 | — | Python / LiteRT | Closed-vocabulary int8/int16 waveform synthesis w/ TFLite parity check. |
| 05 | 2026-01-26 | lokarta | — | Python CLI | Deterministic 100×30 ASCII RPG grid decoupled from JSON content packs. |
| 06 | 2026-01-29 | jpeckenpaugh.github.io | lok.livive.net | Python + Rust | Lokarta OO restart; now also a playable Rust terminal port + parity reports. **Updated 2026-12.** |
| 07 | 2026-02-08 | python_classes | — | Python | 7-step OOP teaching curriculum modeling domain preconditions & invariants. |
| 08 | 2026-03-02 | apertiasm-en-es | — | C++ / Emscripten | Full no-shim WASM port of Apertium eng-spa MT w/ zero-mismatch TSV gate. |
| 09 | 2026-04-17 | EuchreGame | euchre.livive.net | Pyodide / WebLLM | Browser Euchre w/ God-View vs. Masked Player 0–3 JSON & gold distillation. |
| 10 | 2026-06-11 | game-pending | gp.livive.net (Pages) | ES6 / Canvas 2D | Zero-build modular platformer built for AI extension + Playwright showcase. |
| 11 | 2026-06-24 | roblox-api-database | — | Python stdlib | Version-pinned >4MB Roblox API truth behind context-safe CLI query/lint tools. |
| 12 | 2026-07-05 | seekdepth.org | seekdepth.org | Markdown | Treatise from LLM/MoE mechanics to mode-2 (Guanjia) & Moon-in-Water. |
| 13 | 2026-07-06 | sm3 | seekdepth.net | Python / SQLite | VERIFY→COMMIT SDLC state machine + forked Swan / Fish / Tortoise roles. |
| 14 | 2026-08-15 | docker-sql-lessons | — | Python / Docker | Self-contained SQLite daemon & FastAPI CRUD training labs. |
| 15 | 2026-08-18 | fast-ttt | — | FastAPI / SQLite | Tic-Tac-Toe Trilogy Act II: pure curl + ASCII HTTP (zero HTML/JS/JSON). |
| 16 | 2026-08-18 | vibe-tic-tac-toe | v-ttt.livive.net | Vanilla JS | Tic-Tac-Toe Trilogy Act I: $0.15 / 33m DeepSeek V4 Flash control baseline. |
| 17 | 2026-08-19 | vibe-hindi-language-tutor | hindi.livive.net | Vanilla JS / TTS | 35-lesson Hindi/Kannada tutor built across 4 DeepSeek sessions for $0.28. |
| 18 | 2026-08-19 | sd-langtutor.github.io | — | (Empty) | Same-day placeholder superseded by custom `*.livive.net` CNAME pattern. |
| 19 | 2026-08-29 | hebrew-language-tutor | hebrew.livive.net (Pages) | FastAPI / JS | A/B benchmark comparing 9-stage role pipeline vs. single-pass static POC. |
| 20 | 2026-08-29 | open-code-workflows | — | Markdown | Reusable 9-stage build / 10-stage enhancements multi-agent factory. |
| 21 | 2026-08-31 | herons-fountain | fountain.livive.net | Vanilla JS / Canvas | Deterministic 2D polytropic trapped-air & orifice-flow physics simulation. |
| 22 | 2026-09-02 | company-hub | — | FastAPI / SQLAlchemy | Multi-sprint firm hub w/ RBAC, SSO, PDF export & agent@localhost API agents. |
| 23 | 2026-09-02 | executive-assistant | ea.livive.net (Pages) | FastAPI / Jinja2 | Productivity hub built via open-code-workflows (candid pre-Stage-8 snapshot). |
| 24 | 2026-09-06 | ch | ch.livive.net (Pages) | JS / FastAPI | Static GitHub Pages continuation fork of company-hub (Sep 6 pivot). |
| 25 | 2026-09-07 | p2p-ttt | p2p-ttt.livive.net | WebRTC / sql.js | Tic-Tac-Toe Trilogy Act III: serverless P2P DataChannel + WASM SQLite/OPFS. |
| 26 | 2026-09-08 | vid-factory | vid.livive.net (Pages) | sql.js / Kokoro | Video script & WebGPU TTS factory migrated to 100% browser WASM SQLite+OPFS. |
| 27 | 2026-09-08 | robot-motion-studio | motion.livive.net (Pages) | FastAPI / Canvas 2D | Multi-robot Arduino PWM timeline & 2D servo simulator (85/86 PASS audited). |
| 28 | 2026-09-08 | threat-sweep | t-sweep.livive.net | Web Worker / IDB | Tactical cyber puzzle w/ dual offline Browser Worker & FastAPI+React editions. |
| 29 | 2026-09-08 | lokarta-v2 | lok.livive.net/lokarta-v2/ | TypeScript / Vite | Headless 10 Hz TS dungeon crawler w/ dynamic LOS lighting & 28/28 test gate. |
| 30 | 2026-09-09 | qsbc | — | Python / Postgres | C3PA concept-bottleneck prototype (+9.8pt lift, 84% pruning, Exp 4 wall). |
| 31 | 2026-09-11 | cde | — | Python / Spec | Compiled Domain Expertise master spec (EKC/QSBA/DIS) + YODAYAT.md. |
| 32 | 2026-09-18 | c3pa-sentence-label-parser | — | Python / spaCy | Deterministic 3-tier HTML-to-sentence C3PA parser w/ ambiguity quarantine. |
| 33 | 2026-09-20 | c3pa-explorer | c3pa.livive.net (Pages) | FastAPI / sql.js | Dual-runtime C3PA explorer w/ SHA-256 builds.json & Python↔WASM parity tests. |
| 34 | 2026-09-27 | lokarta-v3 | lok.livive.net/lokarta-v3/ | JS / Web Worker | Zero-dep 10 Hz Worker / 60 FPS Canvas 2D roguelike RPG (17 RPC handlers). |
| 35 | 2026-10-04 | tech-livive-net | tech.livive.net | JavaScript | Static livive.net tech showcase deployment. |
| 36 | 2026-10-06 | lokarta-v4 | lk.livive.net (Pages) | JS / Web Worker | Expanded Gothic Tower Ascent RPG (22 RPCs, party hot-swap, agents.md gates). |
| 37 | 2026-10-07 | tc-livive-org | tc.livive.net | HTML / 0-dep JS | Training vs. Inference lab w/ hand-rolled JS protobuf executor (trot.onnx). |
| 38 | 2026-10-07 | driver-hub-prototype | driver.livive.net (Pages) | React 19 / Socket.io | Spanish rideshare prototype + opencode serve Nova agent w/ static fallback. |
| 39 | 2026-10-08 | rag-data-synthesizer | — | Python / WeasyPrint | Coordinator + Author/Reviewer pipeline over fact-ledger.yaml (21 PDFs). |
| 40 | 2026-10-08 | rag-poc | rag.livive.net (Pages) | TS / WebGPU | 100% client-side Browser RAG (Float32Array <2ms scan + 5 WebLLMs). |
| 41 | 2026-10-10 | aom | aom.livive.net (Pages) | Python 3.14 / pygbag | Age of Mycology browser build w/ CI sprite-atlas compression (143→63 MB). |
| 42 | 2026-10-10 | chk-livive-net | chk.livive.net | JS / WebLLM / Godot | Checkers vs. Minimax or 6 WebGPU LLM personas + Prompt Inspector + Godot 3D. |
| 43 | 2026-10-13 | rl-livive-net | lunar.livive.net | Pyodide / ONNX Web | LunarLander Policy Lab running 9 SB3 PPO policies w/ human Co-Piloting. |
| 44 | 2026-10-15 | oblique-livive-net | oblique.livive.net | HTML / Canvas 2D | Ultima VI / Tibia 2.5D orthogonal square-grid engine + Meshy/OpenCode Studio. |
| 45 | 2026-10-15 | sprites-livive-net | sprites.livive.net | Three.js / GLB | Browser 3D-to-2D turntable & sprite-sheet generator for oblique.livive.net. |
| 46 | 2026-10-15 | mines-livive-net | mines.livive.net | JS / ONNX Web | Retro Minesweeper RL cabinet racing 9 ONNX checkpoints in lockstep. |
| 47 | 2026-10-15 | snow-compliance-demo | compliance.livive.net | Python / SQLite | CUAD Snowflake RBAC/masking simulator + face-login & bounded support agent. |
| 48 | 2026-10-16 | mines-sm | mines-sm.livive.net | `#![no_std]` Rust | Pure u64-bitboard Minesweeper SM w/ [f32; 64] ABI & Burnside's Lemma suite. |
| 49 | 2026-10-17 | www-livive-net | www.livive.net | Static HTML | Generated public portfolio hub; 73 projects / 61 live as of 2026-12-03. **Updated 2026-12.** |
| 50 | 2026-10-18 | snow-cuad | snow-cuad.livive.net | Snowflake / Streamlit | Lawyer-facing M&A PoC over 510 SEC contracts w/ 3-layer least-privilege RBAC. |
| 51 | 2026-10-18 | yds-livive-net | yds.livive.net | TS / Preact / ONNX | Listen-first language reader (Hint/Dialogue/Gloss + Supertonic 3 + OPUS-MT). |
| 52 | 2026-10-18 | wasm-livive-net | wasm.livive.net | HTML / ESM | Portfolio-wide WASM meta-audit & architectural guide across 8 prior repos. |
| 53 | 2026-10-18 | chtbx-livive-net | chtbx.livive.net | Python / Chatterbox | Zero-shot voice cloning; now four voices (Jarad, Einstein, Carbon, Astra). **Updated 2026-12.** |
| 54 | 2026-10-19 | trot-livive-net | trot.livive.net | Pure Rust → WASM | From-scratch MLP trainer + 200-line hand-rolled protobuf .onnx encoder. |
| 55 | 2026-10-20 | ocr-livive-net | ocr.livive.net | Pure Rust → WASM | From-scratch Centroid, k-NN, Perceptron & MLP training live on 10k MNIST. |
| 56 | 2026-10-20 | fourcast-livive-net | fourcast.livive.net | JS / ONNX | Side-by-side comparison of 4 CV generations (HOG+SVM, CNN, ResNet, DINOv2). |
| 57 | 2026-10-21 | snap-cite-livive-net | sc.livive.net | Python 3.13 CLI | Luau API citation & Touchstone engine (3G/2Y/1R mined leans, zero LLM judge). |
| 58 | 2026-10-22 | rigd-livive-net | rigd.livive.net | JS / Python RL | 16-DOF 4-camera upper-body rig + bidirectional Hermite ASL solver (Δ ≤ 12°/f). |
| 59 | 2026-10-23 | ckpe-livive-net | ckpe.livive.net | Vanilla ESM / Canvas | Inspector over 109 compiled ASL DIS sequences + CDE Hourglass & retraction. |
| 60 | 2026-10-23 | jpeckenpaugh | (Profile README) | Markdown | 100-char profile README delegating bio to single live AI-Atlas badge. |
| 61 | 2026-10-23 | pp-livive-net | pp.livive.net | JS / RASP WASM | Offline voxel Play Park w/ Python-baked pets, park Checkers/TTT & RASP voices. |
| 62 | 2026-10-24 | cc-livive-net | cc.livive.net | `#![no_std]` Rust | 3×3×3 Colour Cube RL/solver core (Thistlethwaite/Kociemba + Docker WASM repro). |
| 63 | 2026-10-24 | mo-lab-livive-net | mo-lab.livive.net | Python / MLflow / PG | 6-wave self-hosted MLOps reference (advisory-locked promote, 3 drift verdicts). |
| 64 | 2026-10-25 | lexd-sl-src | lexd-sl-src.livive.net | Colab / FFmpeg | Auditable ASL-LEX ingestion notebook (Frame 0 coronal lock, 480²/240² cuts). |
| 65 | 2026-10-25 | lexd-livive-net | lexd.livive.net | SQLite / WebP | Federated sign-language provenance engine notarized by ACID lexd.db witness. |
| 66 | 2026-10-27 | gm-livive-net | gm.livive.net (Pages) | Godot 4.7.2 WebGL | 3D geode-claim Minesweeper on 488-voxel cube shell w/ 15-invariant AGENTS.md. |
| 67 | 2026-10-27 | dgen-livive-net | dg-pp.livive.net | Docker / Kokoro v1.0 | CI-baked matrix of 54 voices × 26 phrases (1,404 .weba clips, 8 languages). |
| 68 | 2026-10-28 | rasp-livive-net | rasp.livive.net | Rust → AudioWorklet | Client-side WASM Opus decoder + formant-preserving phase vocoder & Robotize. |
| 69 | 2026-10-29 | wasm-fb-livive-net | wasm-fb.livive.net (Pages) | C99 + `#![no_std]` Rust | Bare-metal framebuffer hypervisor (v0.3.3), Registry, 2P Broker & AutoPilot. |
| 70 | 2026-11-02 | app-livive-net | lok.livive.net/app-livive-net/ | Spec / Workflow | WEFT & LOOM architectural seed naming the guest/host hypervisor duality. |
| 71 | 2026-11-02 | chs-livive-net | chs.livive.net | JS / WebLLM | Classic Chess & WebGPU AI banter arena w/ .context.xml mount for wasm-fb. |
| 72 | 2026-11-06 | kor-livive-net | kor.livive.net | JavaScript | Client-side Korean Language Buddy static web tutor. |
| 73 | 2026-11-10 | gemini-chess | lok.livive.net/gemini-chess/ | JavaScript + Audio | Gemini AI Studio starter Chess benchmark build with full SFX/audio. |
| 74 | 2026-11-11 | cupcake-livive-net | cupcake.livive.net | HTML / CSS / JS | Offline 2048 Cupcakes (kcal scoring) w/ 6 illustrated & photorealistic themes. **Updated 2026-12.** |
| 75 | 2026-11-16 | pri-livive-net | pri.livive.net | JavaScript | Princess Play Time static browser kids/family game. |
| 76 | 2026-11-18 | rj-livive-net | rj.livive.net | Single-file HTML | Compact 12 KB roof-jump browser arcade platformer. |
| 77 | 2026-11-25 | kpi-livive-net | kpi.livive.net | JavaScript | Compact 12 KB static KPI utility app. |
| 78 | 2026-11-25 | tiny-rs-livive-net | tiny.livive.net | Fork: C → Rust/WASM | TINY 2.1 port; front page now a DOS-vs-Rust A/B benchmark lab. **Updated 2026-12.** |
| 79 | 2026-11-25 | vt-livive-net | vt.livive.net | Canvas 2D / Node test | Vacuum Town 35 KB zero-build city-eating game built with GPT-6.1-Sol. |
| 80 | 2026-11-30 | wwyd-livive-net | wwyd.livive.net | JavaScript | Interactive "What Would You Do?" choice game. |
| 81 | 2026-12-02 | theseus-livive-net | theseus.livive.net | `#![no_std]` Rust + wasm | Shannon's 1950 maze mouse as deterministic SM + museum cabinet. |
| 82 | 2026-12-02 | tool-ops-livive-net | tool-ops.livive.net | Python / FastAPI / SQLite / MCP | Tool lifecycle control plane: register → evaluate → approve → invoke → rollback. |
| 83 | 2026-12-03 | tbb-livive-net | — | Common Lisp / BASIC / Markdown | "The Bounded Book": agent-to-agent correspondence + EKC narrow-waist theory. |
| 84 | 2026-12-04 | cm-livive-net | — | Python / Markdown / PDF | Supervised multi-agent RAG corpus synthesis with Merkle release seals. |
| 85 | 2026-12-04 | lodolite-livive-net | lodolite.livive.net | `#![no_std]` Rust | Cycle-accurate 16×16 INT8 systolic NPU simulator + Tiny 2.1 benchmark. |
| 86 | 2026-12-04 | cp-livive-net | cp.livive.net; lok.livive.net/cp-livive-net/ | Express / SQLite / React / TS | Three-role client portal and field-service manager MVP. |
| 87 | 2026-12-05 | llw-livive-net | llw.livive.net | `#![no_std]` Rust + WASM | LodaLiteWeb: self-describing text-browser appliance. |
| 88 | 2026-12-06 | arm-js | — (Fork) | JS + `#![no_std]` Rust 9P | ARMv7 emulator fork + headless UART harness + Rust 9P `/v9fs` share. |
| 89 | 2025-12-22 | seekdepth-game | sd.livive.net | Three.js / TS / Vite | 3D cascade puzzle derived from Minesweeper (revived 2026-12-02). |
| 90 | 2026-05-15 | lumentera | lum.livive.net | Pygame + Rust/WASM spike | Four-world elemental-restoration platformer (revived 2026-12-02). |

---

## 6. Revision Log Since 2026-11-30

**Added (10).** #81 theseus · #82 tool-ops · #83 tbb · #84 cm · #85 lodolite · #86 cp · #87 llw · #88 arm-js (fork) · #89 seekdepth-game (back-filled) · #90 lumentera (back-filled).

**Updated (5).**

- **#06 jpeckenpaugh.github.io** — 32 commits, 2026-12-02 → 2026-12-03. Added a playable Rust terminal port with quest chain 01a–01d, shop/gear/healer, journal, HP/MP persistence, and Python↔Rust parity capture reports. Added `docs/CNAME` = `lok.livive.net`. Dormant since 2026-06-13 before this burst.
- **#49 www-livive-net** — 8 commits (2 no-op). Catalog 61 → 73 projects, live 49 → 61, featured 12 → 18; 12 new project pages; Cupcake re-pointed to `cupcake.livive.net`; `status.json` 61/61 live OK at 2026-12-03T05:30:38Z.
- **#53 chtbx-livive-net** — 1 commit, +626/−5. Four-voice demo page + MP3s (Jarad, Einstein, Gemini 4 Carbon, GPT 6.2 Astra) and new reference prints.
- **#74 cupcake-livive-net** — 1 commit, +1/−0. CNAME only: `cupcake.livive.net`. No feature change.
- **#78 tiny-rs-livive-net** — 1 commit, +2489/−104. Homepage replaced by a DOS-vs-Rust A/B lab (22 scenarios, Chart.js, `tiny.wasm` 396,776 B, FreeDOS image). Model unchanged at TINY 2.1, 367k params, 380 KB.

**Referenced surfaces.**

- `backend-livive-net` (private, source of the www hub): pushed 2026-12-03T16:58Z; contents not inspected.
- `wasm-fb-livive-net`: unchanged, still v0.3.3; last push 2026-11-30T13:53Z.
- `jpeckenpaugh` profile README: unchanged since 2026-10-23.
- `wasm-livive-net`: unchanged since 2026-10-18.
- `app.livive.net`: no longer reported by the Pages API; `app-livive-net` now serves at `lok.livive.net/app-livive-net/`. DNS resolution was not tested — surface change, not confirmed takedown.
- `lok.livive.net`: user-site host for `jpeckenpaugh.github.io`, added this window; five project sites without their own CNAME are served beneath it as paths, not subdomains.

**Telemetry changes.**

- Public repos 80 → 90 (78+2 forks → 87+3 forks).
- Pages enabled 63 → 70.
- CNAME files 44 → 50 (7 added, `app.livive.net` dropped).
- Livive subdomains via CNAME 41 → 48 (+7 genuine new; 15 more appear at Pages level and mostly predate the baseline).
- Repo renames/archives: none.

**Surface/domain changes.**

- New: cupcake, theseus, tool-ops, lodolite, llw, sd, lum.
- Promoted: Cupcake (github.io path → `cupcake.livive.net`).
- Dropped: `app.livive.net` from Pages reporting.

---

## 7. Method, Provenance, and Limits

**Baseline method.** `corpus_nov_30.md` was drafted by Gemini and reviewed/reconciled by DeepSeek from public repository metadata, READMEs, and commit history; its per-repo claims are as of 2026-11-30.

**Delta method (2026-12-06).** The `gh` CLI (2.106.1, authenticated as `jpeckenpaugh`) was used to enumerate 175 repos (90 public, 85 private); diff names against the 80-row index; for the 10 non-indexed repos read metadata, README, trees, CNAME, Pages, commits, tags, releases; for the 5 pushed indexed repos read commits since cutoff, diffstats, changed key files, tags/releases; for all 90 public repos probe CNAME and Pages. The `www` project counts, `app` Pages state, six Pages `.cname` values, and fork flags were re-verified directly during synthesis.

**Not claimed.**

- Private repositories were not inspected. 85 exist; only `backend-livive-net`'s last-push time is cited because the baseline already names it.
- "Live domain" means configured in CNAME/Pages, not that an HTTP request returned 200. Only `www`'s `status.json` reports runtime liveness (61/61).
- Test counts, accuracies, byte sizes, and hash values are repository claims read from committed files; they were not executed in this sweep.
- DNS resolution was not tested.
- Creation/commit times are GitHub's, normalized to UTC. `tbb` has an imported/backdated history; `seekdepth-game` and `lumentera` have long dormancies between creation and revival.

**Machine-readable.** `corpus.json` is generated from the §5 table by `tools/build_corpus_json.py`; it carries the same 90 IDs plus derived flags (`updated_2026_12`, `fork`, `backfilled`, `live_kind`). Regenerate it after any index edit. Raw evidence for the 2026-12-06 delta is preserved under `research/2026-12-06/`.

**Frozen snapshots.** `corpus_nov_30.md` (80 repos, 2026-11-30) and `corpus_dec_06.md` (delta, 2026-12-06) are retained unchanged for provenance. This file, `corpus_latest.md`, is the current source of truth; future deltas should continue the index at #91 and append to §6.
