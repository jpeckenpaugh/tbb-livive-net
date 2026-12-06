# Track A — New / Unindexed Projects

Snapshot baseline: `corpus_nov_30.md`, 80 public repos, as of **2026-11-30T18:22:43Z**.
Scope: 10 public repos absent from the corpus index. The 8 post-snapshot repos are
listed first (chronological by creation), then the 2 older-but-unindexed repos.

Method: `gh repo view`, raw README/AGENTS/docs, `git/trees/HEAD` (+recursive),
`contents/CNAME`, `pages`, commits (up to 40), tags, releases. All repos are
`jpeckenpaugh/*` unless noted. "Inferred" marks reasoning not stated by a file.

---

## Post-snapshot repos

### 1. theseus-livive-net
- **Created:** 2026-12-02T08:36:34Z · **Last push:** 2026-12-02T22:29:59Z
- **Description:** no_std Rust simulation of Claude Shannon's 1950 maze mouse Theseus:
  reconfigurable 5x5 maze, relay memory, historical autopilot, RL action API, X-ray
  browser demo (carriage, magnet, relays, reed switches).
- **Live:** https://theseus.livive.net/ — `CNAME` = `theseus.livive.net`; Pages
  `status: built`, `build_type: workflow`, source `main:/`.
- **Stack:** Rust `#![no_std]`, zero deps for core (`lib.rs`); `crates/theseus-wasm`
  (wasm-bindgen 0.2.129); `crates/theseus-lab` (policies, arena, faults, predictor);
  static JS/browser shell in `web/` (no rules in JS). Vendored submodules:
  `TheseusSimProcessing`, `TheseusSoftware`, `mines-sm`, `cc-livive-net`,
  `chtbx-livive-net`.
- **Role in corpus:** A faithful, deterministic reimplementation of Shannon's Theseus
  maze mouse as a no_std state machine, wrapped in a museum-grade interactive browser
  cabinet. It exposes both the historical explore/goal autopilot and a generic
  `apply(Action)` surface for RL. Adds a "Workshop" Lab with four policy presets and a
  "Pest Control" fault arena (nine physical faults, Clean/Shared/Independent modes).
- **Verification / determinism evidence:**
  - `tests/engine.rs`, `tests/historical.rs`, `tests/proptest.rs`.
  - `docs/verification.md` (static `node --check`, JSON validation, `cargo test`).
  - 5 historical `.maze` layouts validated; README claims 700+ random solvable mazes
    from blank memory; known limitation: exploration can loop after a learned route is
    walled off.
  - `docs/sources/SOURCES.md` with mirrored 1951/1952 scans and checksums;
    `docs/sources/transcripts/*.md`.
  - `pest-1` predictor: 18-feature multinomial logistic regression, **89.9% held-out
    top-1 accuracy** (README; weights in `crates/theseus-lab/src/predictor_weights.rs`).
  - Observation ABI = 168 floats; `state_key()` packs state into `u128` for replay.
  - No tags, no releases.
- **Helix placement:** Extends **wasm-fb / WEFT-LOOM** (no_std Rust SM guest + static
  WASM browser host; explicitly built on the `mines-sm → cc-livive-net → wasm-fb`
  lineage per `docs/corpus-notes.md`). Also sits beside **mines / chess / checkers** as a
  new historical-robot state-machine game, and feeds the **Theseus/Shannon** thread
  shared with `tbb-livive-net` and `loombench`.

### 2. tool-ops-livive-net
- **Created:** 2026-12-02T23:23:51Z · **Last push:** 2026-12-03T08:16:08Z
- **Description:** "Livive ToolOps Suite — governance layer for registering, evaluating,
  promoting, invoking, monitoring, and rolling back company tools backed by hosted MCP
  servers and CLI adapters. Public demo: https://tool-ops.livive.net/"
- **Live:** https://tool-ops.livive.net/ — `CNAME` = `tool-ops.livive.net`; Pages
  `build_type: legacy`, source `main:/`.
- **Stack:** Python 3.12 (`uv`, `.python-version`), FastAPI gateway, SQLite registry,
  evaluation worker, MCP + CLI adapters, `toolops` operator CLI; Docker/Compose with
  live `@modelcontextprotocol/server-everything@2.4.0` and `mcp-server-time` via
  `mcp-proxy`; server-rendered demo console.
- **Role in corpus:** A self-hosted control plane for agent-usable tools: register a
  version, evaluate it against contract/golden cases, require human approval, promote to
  an active generation, invoke through a gateway, detect drift, and roll back. It is the
  governance/infrastructure counterpart to the many game/SM guest repos — a lifecycle
  and audit layer for hosted MCP servers and CLI programs.
- **Verification / determinism evidence:**
  - `docs/verification-report.md`: **11/11 concept scenarios pass**, **53 pytest tests**,
    **64 acceptance checks** (`scripts/verify.sh`), separate cold-Compose
    `scripts/compose-verify.sh` run.
  - Verified snapshot resolved from HEAD at run time (`9244938…`); evidence in
    `var/verify08/` (gitignored), JUnit XML per suite.
  - Digest-pinned containers (base image digests, server pins, `uv` 0.13.1).
  - Determinism/audit: invocations stored with request IDs and SHA-256 digests; drift
    detection records `golden_regression`; self-approval blocked; promotion race yields
    exactly one `200` + one `409 stale_generation`.
  - Known gaps documented (504/429 not exercised; deprecation/revocation, secret
    resolution, retries not implemented; memory bounding unverified on macOS).
  - No tags; no releases. Contains a copy of `corpus_nov_30.md` and six reference
    submodules.
- **Helix placement:** Extends **governance / AGENTS.md** motif — it externalizes the
  agent governance discipline (roles, approval gates, PM rulings, audit) into a running
  tool-lifecycle service. (Inferred) also the operational backbone that could govern the
  MCP/hosted-tool surfaces used by the other browser/WASM demos.

### 3. tbb-livive-net
- **Created:** 2026-12-03T03:39:40Z · **Last push:** 2026-12-03T03:42:30Z
- **Description:** "\"The Bounded Book\" — a multi-agent experiment in Empirical Knowledge
  Compilation."
- **Live:** none. No `CNAME` (404), no Pages (404), no homepageUrl.
- **Stack:** No application code. Common Lisp (`.lisp`), 1970s-style BASIC (`.bas`),
  Markdown journals/reports, PDFs. Files: `conduit/` (day-0…day-7 logs,
  `weighted-maze.lisp`, `simple-maze-basic/maze.bas` + outputs, sidecar PDFs),
  `journal-1950/`, `journal-oo/`, `gemini/episodes/00–04`, `gpt-session.md`,
  `einstein-session.md`, `nested_freefall_theory.md`, `companion/shannon-maze-source.md`.
- **Notes:** there is **no README** (404) — the closest overviews are
  `nested_freefall_theory.md` and `gpt-session.md`. Commits begin **2026-11-30T18:23:52Z**,
  i.e. ~1 minute after the snapshot, though the repo object was created 2026-12-03
  (imported/backdated history).
- **Role in corpus:** A literary/theoretical multi-agent experiment: two model personas
  ("GPT-6.2 Astra" and "Einstein") exchange letters about Shannon's Theseus across a
  fictional book, while `nested_freefall_theory.md` frames a compression/narrow-waist
  theory of nested knowledge. The conduit artifacts (Lisp weighted-maze, BASIC maze) are
  period-flavored analogies, not a simulator.
- **Verification / determinism evidence:**
  - `companion/shannon-maze-source.md` records SHA-256 of the local six-page Macy excerpt
    (`50b5a181…`) and downloaded source volume (`5cd6ca10…`), plus a pixel-identical
    Poppler extraction check; notes a word-by-word collation against the 1952 printing
    remains open.
  - `conduit/backpass/*/run-output.txt` and `*-output.txt` capture program outputs.
  - No tests, no CI, no tagged releases.
- **Helix placement:** **NEW MOTIF** — agent-to-agent literary correspondence /
  "Empirical Knowledge Compilation" / narrow-waist compression theory. Strong thematic
  overlap with **theseus-livive-net** and loombench (Shannon/Theseus), but method is
  narrative/speculative rather than an SM.

### 4. cm-livive-net
- **Created:** 2026-12-04T04:33:16Z · **Last push:** 2026-12-04T11:22:00Z
- **Description:** "Cafe Marte"
- **Live:** none. No `CNAME` (404), no Pages (404).
- **Stack:** Python tooling (`scripts/render_scenario.py`, `extract_pdf_text.py`,
  `release_seal.py`); Markdown/PDF corpus; git submodule `rag-data-synthesizer/`
  (read-only engine); `.opencode/` agent seat profiles (hypervisor, coordinator, author,
  reviewer, superdo); `scenarios/`, `releases/`, `reports/`.
- **Role in corpus:** A supervised multi-agent corpus-synthesis host. A Hypervisor frames
  scope and spawns Coordinators; Coordinators spawn bounded Authors and independent
  Reviewers to invent fictional document corpora (Cafe Marte on Mars; Aurelia Library and
  City Hall) for RAG testing. Deliberately non-Earth facts so pretrained models cannot
  answer from memory.
- **Verification / determinism evidence:**
  - **Nested Merkle release seals**: `releases/cafe-marte-v1` (42 files, 561,229 bytes,
    Merkle root `6d3f8061…`, seal `7e971bf7…`) and `releases/aurelia-civic-v1`
    (98 files, 1,615,109 bytes, Merkle root `51ee19b2…`, seal `63090c44…`); annotated
    tags `cafe-marte-v1`, `aurelia-civic-v1`.
  - `scripts/release_seal.py verify`; `SEAL.txt` gold stamps.
  - Matrix: Cafe Marte 65-cell `(Query × Capability)` matrix, 60 page-verified; G0–G6
    gates passed. Isolation + copied-fact scan passed for the two civic corpora.
  - `AGENTS.md`: 13 binding rules, seat gates G0a/G0b, run gates G0–G7, "frame, don't
    fill", no external grounding below Hypervisor.
  - Known v1 defects recorded (M-06 evaluation legend duplicated; boilerplate similarity
    139 shared 8-grams vs Cafe Marte).
- **Helix placement:** Extends **governance / AGENTS.md** (supervised seat hierarchy,
  interrogation→resolution envelopes, gates) and is the corpus-production engine for the
  document-corpus line itself. (Inferred) the "host" counterpart to `rag-data-synthesizer`.

### 5. lodolite-livive-net
- **Created:** 2026-12-04T06:57:30Z · **Last push:** 2026-12-04T10:55:28Z
- **Description:** Deterministic, zero-allocation (`#![no_std]`) Rust simulation of a
  256-core (16×16) weight-stationary systolic NPU at 500 MHz (0.256 TOPS), cycle-accurate
  INT8 wavefront / utilization / quantization inspection.
- **Live:** https://lodolite.livive.net/ — `CNAME` = `lodolite.livive.net`; Pages
  `build_type: legacy`, source `main:/`; raw-WASM browser demo.
- **Stack:** Rust `#![no_std]`, zero deps, `unsafe` forbidden; separate std crates for
  tests/benches; benchmarks `workloads`, `streaming`, `shadow`, `mesh` (`harness = false`);
  `benchmarks/tiny` standalone workspace; `web/` raw WASM + `build.sh`; `Makefile`.
- **Role in corpus:** A transparent, cycle-accurate hardware simulator for an INT8
  systolic NPU, used to study wavefronts, pipeline utilization, weight streaming/shadowing,
  a 2×2 tensor-parallel mesh, and int8 quantization error. It doubles as the accelerator
  target for the Tiny 2.1 transformer benchmark.
- **Verification / determinism evidence:**
  - `tests/bit_exact.rs`, `tests/streaming.rs`, `tests/shadow.rs`, `tests/mesh.rs`.
  - Every benchmark validates against a naive scalar `i32` reference and asserts exact
    cycle tuples before timing; median of ≥5 runs.
  - **Tiny 2.1 results** (`docs/TINY_BENCHMARK_RESULTS.md`): token identity 22/22 and
    128/128 accelerator-vs-CPU; answer accuracy 22/22; Q9 cycle tuples batch 1/22/128 =
    **824 / 1,328 / 3,872** exact; batched prefill U-total ~44–49%.
  - Explicit public constants (`DIM=16`, `CLOCK_HZ=500e6`, `LOAD_CYCLES=16`,
    `COMPUTE_CYCLES=47`, `TILE_TOTAL_CYCLES=63`); `docs/DECISIONS.md` lists deviations.
  - `make web-check` verifies committed WASM is byte-identical.
  - Tags: `tiny-m1`, `tiny-m2`, `tiny-m2.1`, `tiny-m2.2`, `tiny-m3`; no GitHub releases.
- **Helix placement:** **NEW MOTIF** — deterministic systolic-NPU / int8 accelerator
  emulation and Tiny-transformer benchmarking. Shares the no_std + Windows-free WASM +
  exact-cycle determinism discipline of **wasm-fb / WEFT-LOOM**, but the hardware-model
  subject is genuinely new. Directly powers `llw-livive-net` and `arm-js` submodule work.

### 6. cp-livive-net
- **Created:** 2026-12-04T21:41:02Z · **Last push:** 2026-12-05T08:56:44Z
- **Description:** "Lightweight Client Portal and Field Service Manager (FSM) MVP —
  customers, field installers, business owners; shared job messaging, quoting, invoicing."
- **Live:** README says https://cp.livive.net (custom deploy behind nginx). No `CNAME`
  (404); GitHub Pages enabled at **http://lok.livive.net/cp-livive-net/** (build report,
  `build_type: legacy`, no cname).
- **Stack:** Backend Express + better-sqlite3 (Node, `server/src/routes/*`: auth, jobs,
  messages, quotes, invoices, users); frontend React + Vite + TypeScript (`web/src/pages`,
  components); Pytest + httpx E2E (`tests/test_lifecycle.py`, `tests/test_security.py`);
  CI `ci.yml` with Playwright screenshots + Markdown/HTML/PDF report.
- **Role in corpus:** A concrete full-stack business application MVP — a three-role
  (Admin/Technician/Customer) client portal and field-service manager around a single Job
  record, with quotes, invoices (integer cents), messaging, and role-gated routes. Less
  research-flavored than the SM/WASM line; it is the "real product" branch of the corpus.
- **Verification / determinism evidence:**
  - E2E suite boots a throwaway backend on a temp SQLite DB, polls `/health`, tears down;
    `test_lifecycle.py` covers signup→job→message→quote→approve→assign;
    `test_security.py` covers auth/validation/CSRF/RBAC negatives.
  - CI pipeline: pytest + Playwright screenshots + published build report to Pages.
  - Documented conventions: HttpOnly `sid` session cookie, CSRF via
    `X-Requested-With: XMLHttpRequest`, ISO-8601 UTC dates, integer-cent money.
  - No tags; no releases. No determinism hashes.
- **Helix placement:** **NEW MOTIF** — full-stack business-ops SaaS/portal. (Inferred)
  its CI "build report → Pages" provenance pipeline echoes the corpus's broader
  artifact/verification discipline, but the domain is new.

### 7. llw-livive-net
- **Created:** 2026-12-05T08:08:40Z · **Last push:** 2026-12-05T14:26:21Z
- **Description:** "LodaLiteWeb"
- **Live:** https://llw.livive.net/ — `CNAME` = `llw.livive.net`; Pages
  `build_type: workflow`, source `main:/`.
- **Stack:** Rust `#![no_std]` core (`lodalite-web-rs`), no_std Wasm adapter
  (`lodalite-web-wasm`), JS hypervisor (`browser-demo`), Python static server
  (`lodalite_web.py`); submodules `cp-livive-net`, `lodolite-livive-net`,
  `wasm-fb-livive-net`.
- **Role in corpus:** A deterministic, inspectable text-browser "appliance" implemented
  as a no_std Rust state machine that emits its own manifest/contract, screen, help,
  manual, policy, report, and provenance. The host reads the machine's declared shape and
  drives it with semantic action IDs; Rust owns all layout, timing, policy, and output.
  The `V8_APPLIANCE_SOW.md` extends it toward metadata/logs/storage/heap/GC/engine
  lifecycle (ECMAScript engine still deferred).
- **Verification / determinism evidence:**
  - `CONCEPTS.md` current verification: **18 Rust core tests + 2 snapshot tests**;
    viewer **6/6 exact**; ABI 16; Wasm ~279 KiB; guest memory ~1.56 MiB.
  - Logical clock (1000/60/10/1 Hz, integer ticks, no wall clock in Rust);
    contract fingerprint = FNV-1a over contract projection (volatile build data excluded);
    build provenance (git commit/tree/dirty, rustc, cargo, target, features, build id).
  - `V8_APPLIANCE_SOW.md` WP1–WP5 marked implemented with file evidence (`telemetry.rs`,
    `storage.rs`, `heap.rs`, `gc.rs`, `engine.rs`).
  - Tag/release `v0.0.1`.
- **Helix placement:** Strongly extends **wasm-fb / WEFT-LOOM** — self-describing no_std
  guest + JS host + WASM, self-emitting contract, deterministic logical time, browser
  appliance framing. Also reuses `cp-livive-net` screen snapshots as its viewer content.

### 8. arm-js (FORK)
- **Created (fork):** 2026-12-06T19:28:50Z · **Last push:** 2026-12-06T19:38:17Z
- **Fork of:** `ozaki-r/arm-js` (upstream created 2012-06-03, last push 2014-02-11,
  **283 stars**, JavaScript); `isFork: true`, base commit `5afce12`.
- **Description:** "An ARM emulator written in JavaScript — reborn in the era of rust
  no_std state machines."
- **Live:** none. No `CNAME` (404), no Pages (404). Legacy demo served locally on
  port 8181 (`misc/simple-http-server.rb`).
- **Stack:** Upstream JavaScript ARMv7-A / Versatile Express emulator (`js/`, boots Linux
  3.10.29 + busybox); local additions: Node headless UART harness (`misc/headless.js`),
  Rust `no_std` 9P2000.u engine (`rust/arm9p`, 11 tests) + wasm bridge
  (`rust/arm9p-wasm`), host-directory `/v9fs` share, automated eval (`eval.sh`, `eval/`),
  Python eval suite, submodules `tiny-rs`, `lodolite`, `wasm-fb`, `jpeckenpaugh.github.io`.
- **Role in corpus:** A research fork that keeps the historical browser emulator intact
  while adding a headless terminal harness and a Rust no_std 9P engine compiled to wasm,
  exporting a host directory to the guest over virtio-9p. It is explicitly a
  determinism/time/entropy and "dimensional reduction" probe, with a proposed ARMv6 +
  Linux 3.10 Rust initiative (proposal only; M0 oracle gate not passed).
- **Verification / determinism evidence:**
  - `docs/status.md`: headless boot to `~ #`; Rust 9P `cargo test` → **11 passed**;
    wasm selftest → **15 checks**; automated eval → **22 tests (20 pass, 2 skipped),
    45/45 guest checks**; guest writes 2 KiB / 10 KiB / **1 MiB** verified byte-for-byte.
  - `rust/arm9p` includes 4 fuzz/oversize-frame guard tests + 11 protocol tests.
  - Documented fixes: virtio descriptor-chain layout, SP804 timer corrected 100 kHz → 1 MHz.
  - Tags: `checkpoint-2026-12-06`, `handoff-2026-12-06`; no releases.
  - Known defects recorded (KI-1 `sleep`/`MCR p1`, KI-8 large-file `tail` on `/v9fs`,
    KI-4 browser File System API removed).
- **Helix placement:** Extends **wasm-fb / WEFT-LOOM** (host/guest boundary, Rust no_std
  engine + wasm bridge) and the **split-compute** thread (JS front end + Rust compute).
  Also a determinism/entropy research probe adjacent to `lodolite` and `tiny-rs`.

---

## Older repos never indexed

### 9. seekdepth-game (created 2025-12-22; re-pushed 2026-12-02)
- **Created:** 2025-12-22T16:23:30Z · **Last push:** 2026-12-02T16:43:19Z
- **Description:** (empty)
- **Live:** https://sd.livive.net/ — `CNAME` = `sd.livive.net`; Pages
  `build_type: workflow`, source `main:/`.
- **Stack:** Original Python/Kivy desktop app (`main.py`, `game/*.py`; KivyMD removed
  deliberately) kept as rules reference; **product** is a Three.js + TypeScript/Vite SPA
  (`web/`, `three ^0.187`, `vitest`), deployed via `.github/workflows/deploy-gh.yml`.
- **History:** created and developed 2025-12-22 (Python/Kivy); dormant; then on
  2026-12-02 rewritten as a browser Three.js build with title screen, tutorial, x-ray,
  and deploy workflow.
- **Role in corpus:** A 3D cascade puzzle game inspired by Minesweeper: rotate a cube,
  select/clear contiguous runs, multiplier cells, crumble mechanic, 1-player AI /
  2-player / demo modes. Original Kivy build is retained only as the rules reference; the
  browser build is the shipped product.
- **Verification / determinism evidence:**
  - `web/tests/model.test.ts`, `session.test.ts`, `tutorial.test.ts` — AGENTS.md states
    **18 vitest cases** (rules, tutorial setup, previews).
  - `npm run smoke` (headless Chrome: title→rules→game→clear→rotate→x-ray) and
    `npm run playthrough` (full game, replay, tutorial, AI, mobile) in `web/scripts/`.
  - Python syntax gate: `py_compile` over `main.py` + `game/*.py` required per change.
  - `web/docs/game-design.md` documents a measured crumble problem and unimplemented
    staged mechanics (P1–P4). No tags; no releases.
- **Helix placement:** Extends **mines** motif — a 3D, turn-based Minesweeper-derived
  cascade game. The browser build shares the corpus's Three.js/WASM-browser deployment
  pattern but has no Rust/WASM core.

### 10. lumentera (created 2026-05-15; re-pushed 2026-12-02)
- **Created:** 2026-05-15T04:02:10Z · **Last push:** 2026-12-02T18:26:31Z
- **Description:** "Lumentera: Reclaim the Light"
- **Live:** https://lum.livive.net/ — `CNAME` = `lum.livive.net`; Pages
  `build_type: workflow`, source `main:/`.
- **Stack:** Python/Pygame prototype split by responsibility (`main.py`, `settings.py`,
  `assets.py`, `sound.py`, `entities.py`, `level.py`, `rendering.py`, `game.py`); assets
  (sprite frames, per-world environment/nature, HUD, effects); **Rust/WASM spike**
  (`rust/src/lib.rs`, `rust/web/host.js`, `tools/build_rust.py`, `tools/serve_rust.py`,
  `tools/parity_harness.py`) referencing `wasm-fb-livive-net` as a submodule.
- **History:** long `wip` development May–June 2026; dormant; revived 2026-12-02 with the
  Rust/WASM spike, CI/Pages, cross-target parity harness, and campaign features.
- **Role in corpus:** A standalone elemental-restoration platformer: four worlds
  (Earth/Water/Air/Fire) each with a native hero and element-gated ability, tier-based
  progression, enemies, pipes, collectible spores, and procedural audio. The Pygame build
  is the reference; the Rust/WASM spike tests a deterministic guest + JS hypervisor.
- **Verification / determinism evidence:**
  - Python syntax gate: `py_compile` over the eight modules.
  - Rust spike (`docs/rust-wasm-spike.md`): `cargo test` for guest determinism/tiers/pipe;
    `tools/parity_harness.py` records a browser trace, replays natively, asserts identical
    state hash — last run matched at **`335baae6` over 163 ticks**; record/replay produces
    `REPLAY MATCH`; two 1200-tick replays produce identical hashes.
  - CI gates: 200 KB wasm / 6 MB atlas size limits; measured `guest.wasm` **57.4 KiB**,
    all four atlases ~3.96 MiB, 60 fps.
  - No tags; no releases.
- **Helix placement:** **NEW MOTIF** for the game itself (4-world elemental platformer).
  The Rust/WASM spike extends **wasm-fb / WEFT-LOOM** (deterministic guest + JS host,
  host-fed atlases, fixed 60 Hz, state-hash parity).

---

## Cross-cutting observations

- **Live-domain cluster:** theseus, tool-ops, lodolite, llw, seekdepth, lumentera all
  publish on `*.livive.net` custom domains; cp uses `cp.livive.net` (app) plus a Pages
  build report at `lok.livive.net/cp-livive-net/`. tbb, cm, and arm-js have no live site.
- **New-motif count:** genuinely new subject matter = lodolite (systolic NPU), cp
  (business FSM portal), tbb (agent correspondence / knowledge compilation), lumentera
  (platformer). Everything else extends wasm-fb/WEFT-LOOM, mines, or governance/AGENTS.md.
- **Determinism/verification is the through-line:** exact-cycle counters and reference
  comparisons (lodolite), state-hash parity (lumentera, theseus), nested Merkle seals (cm),
  range-resolved acceptance suites + JUnit evidence (tool-ops), and machine-readable eval
  status (arm-js).
- **GAPS:** tbb has no README, no CNAME, no Pages, no tests. cp has no CNAME on the repo
  (app deploy lives outside GitHub Pages). arm-js is a fork of a 2012 project; only local
  deltas were authored. several repos have no tags/releases (theseus, tool-ops, tbb, cp,
  seekdepth, lumentera, arm-js). All Pages configs verified built where present.
