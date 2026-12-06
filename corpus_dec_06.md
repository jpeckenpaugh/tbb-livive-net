# Corpus Delta: 2026-11-30 → 2026-12-06

## About This Document

This is the first delta against `corpus_nov_30.md` (snapshot: **2026-11-30 13:22:43 -0500** = `2026-11-30T18:22:43Z`). It is additive: the original file is unchanged and remains the baseline index. New projects continue the corpus numbering at **#81**.

Cast for this delta:

- **Jarad Peckenpaugh** — the human whose public work is catalogued.
- **DeepSeek V4.1-Flash** — synthesis and project management; wrote this file.
- **Three parallel research tracks** — one per area (new projects, indexed-repo updates, telemetry/surfaces), each using the authenticated `gh` CLI and leaving raw notes in the working directory.

Window: `2026-11-30T18:22:43Z` → `2026-12-06T20:02:19Z` (six days). All timestamps are normalized to UTC; repository dates shown as `YYYY-MM-DD`.

## Delta at a Glance

| Metric | `corpus_nov_30` | Now | Delta |
|---|---|---|---|
| Public repositories | 80 (78 original + 2 forks) | **90 (87 + 3)** | **+10** (9 original + 1 fork) |
| Created after snapshot | — | **8** | +8 |
| Older, never indexed | — | **2** | +2 |
| Indexed repos with pushes in window | — | **5** | +5 |
| GitHub Pages enabled | 63 | **70** | +7 |
| CNAME files present | 44 | **50** | +6 (7 added, 1 dropped) |
| `*.livive.net` subdomains via CNAME file | 41 | **48** | +7 |
| Distinct livive hostnames via Pages API | not counted | **63** | +15 Pages-only, pre-existing |
| New custom domains | — | **7** | +7 |
| Repo renames / archives | 0 | **0** | 0 |

The character of the week is **not purely greenfield**. Eight repos are new, but two of the ten additions are dormant repos revived (one created in Dec 2025, one in May 2026), and one indexed repo (`jpeckenpaugh.github.io`) woke after a 5.5-month dormancy for a 32-commit burst. The no_std/WEFT-LOOM platform is also consolidating: three of the new repos vendor earlier corpus repos as submodules.

---

# 1. New Projects

Ten public repos exist that are not in the 80-entry index. Eight were created after the snapshot; two predate it but were never catalogued. Entries #81–#88 are post-snapshot (chronological), #89–#90 are the older unindexed pair.

| # | Created | Repository | Live Domain / Pages | Stack | One-Line Role |
|---|---|---|---|---|---|
| 81 | 2026-12-02 | theseus-livive-net | theseus.livive.net | Rust `#![no_std]` + wasm-bindgen | Shannon's 1950 maze mouse as a deterministic SM + museum cabinet |
| 82 | 2026-12-02 | tool-ops-livive-net | tool-ops.livive.net | Python / FastAPI / SQLite / MCP | Tool lifecycle control plane: register → evaluate → approve → invoke → rollback |
| 83 | 2026-12-03 | tbb-livive-net | — (no Pages) | Common Lisp / BASIC / Markdown | "The Bounded Book": agent-to-agent correspondence + EKC narrow-waist theory |
| 84 | 2026-12-04 | cm-livive-net | — (no Pages) | Python / Markdown / PDF / `.opencode` seats | Supervised multi-agent RAG corpus synthesis with Merkle release seals |
| 85 | 2026-12-04 | lodolite-livive-net | lodolite.livive.net | Rust `#![no_std]`, zero deps | Cycle-accurate 16×16 INT8 systolic NPU simulator + Tiny 2.1 benchmark |
| 86 | 2026-12-04 | cp-livive-net | cp.livive.net (app); `lok.livive.net/cp-livive-net/` (report) | Express / SQLite / React / Vite / TS | Three-role client portal and field-service manager MVP |
| 87 | 2026-12-05 | llw-livive-net | llw.livive.net | Rust `#![no_std]` + no_std WASM + JS host | LodaLiteWeb: self-describing text-browser appliance |
| 88 | 2026-12-06 | arm-js | — (fork, no Pages) | JS + Rust `#![no_std]` 9P / WASM | ARMv7 emulator fork + headless UART harness + Rust 9P `/v9fs` share |
| 89 | 2025-12-22 (revived 2026-12-02) | seekdepth-game | sd.livive.net | Three.js / TypeScript / Vite (+ Kivy reference) | 3D cascade puzzle derived from Minesweeper |
| 90 | 2026-05-15 (revived 2026-12-02) | lumentera | lum.livive.net | Python / Pygame + Rust/WASM spike | Four-world elemental-restoration platformer |

## 81. theseus-livive-net

**Live:** `theseus.livive.net` (CNAME + Pages, `build_type: workflow`). **Created** 2026-12-02T08:36Z.

A faithful, deterministic reimplementation of Claude Shannon's 1950 maze mouse, Theseus: a configurable 5×5 maze with relay memory, a historical autopilot, a generic `apply(Action)` RL surface, and an X-ray browser cabinet showing carriage, magnet, relays, and reed switches. The Rust core is `#![no_std]` with zero dependencies; all rules live in Rust, none in the JS shell.

- **Evidence:** `tests/engine.rs`, `tests/historical.rs`, `tests/proptest.rs`; `docs/verification.md`; 5 historical maze layouts + README claim of 700+ random solvable mazes; observation ABI = 168 floats; `state_key()` packs state to `u128` for replay; `docs/sources/SOURCES.md` mirrors 1951/1952 scans with checksums. The `pest-1` fault predictor reports 89.9% held-out top-1 accuracy (weights committed).
- **Helix:** Extends **wasm-fb / WEFT-LOOM**; `docs/corpus-notes.md` explicitly places it on the `mines-sm → cc-livive-net → wasm-fb` lineage. Vendors `mines-sm`, `cc-livive-net`, `chtbx-livive-net` as submodules. Also opens a historical-robot sub-motif shared with `tbb`.
- **Gaps:** no tags/releases; README notes exploration can loop after a learned route is walled off.

## 82. tool-ops-livive-net

**Live:** `tool-ops.livive.net` (CNAME + Pages). **Created** 2026-12-02T23:23Z.

A self-hosted governance layer for agent-usable tools: register a version, evaluate against contract/golden cases, require human approval, promote to an active generation, invoke through a gateway, detect drift, and roll back. Backed by hosted MCP servers (`server-everything@2.4.0`, `mcp-server-time`) and CLI adapters.

- **Evidence:** `docs/verification-report.md` — 11/11 concept scenarios, 53 pytest tests, 64 acceptance checks (`scripts/verify.sh`), plus a cold-Compose run; JUnit XML per suite; digest-pinned containers; invocations stored with request IDs and SHA-256 digests; self-approval blocked; promotion race yields exactly one `200` and one `409 stale_generation`.
- **Helix:** Extends the **governance / AGENTS.md** motif — the seatbelt discipline externalized into a running service. Also the operational backbone for MCP/tool surfaces used by other demos (inferred).
- **Gaps (documented in-repo):** 504/429 paths not exercised; deprecation/revocation, secret resolution, retries unimplemented; memory bounding unverified on macOS. No tags/releases.

## 83. tbb-livive-net

**Live:** none (no CNAME, no Pages). **Created** 2026-12-03T03:39Z; commit history begins `2026-11-30T18:23:52Z`, one minute after the snapshot (imported/backdated history).

"The Bounded Book": two model personas ("GPT-6.2 Astra" and "Einstein") exchange letters about Shannon's Theseus across a fictional book, while `nested_freefall_theory.md` frames a compression / narrow-waist theory of nested knowledge. The `conduit/` artifacts are period-flavored analogies — a weighted maze in Common Lisp, a maze in 1970s BASIC — not a simulator.

- **Evidence:** `companion/shannon-maze-source.md` records SHA-256 of a six-page Macy excerpt (`50b5a181…`) and the downloaded source volume (`5cd6ca10…`), with a pixel-identical Poppler extraction check; a word-by-word collation against the 1952 printing remains open. Program outputs captured under `conduit/backpass/*/`.
- **Helix:** **NEW MOTIF** — agent-to-agent literary correspondence / Empirical Knowledge Compilation theory. Strong thematic overlap with #81 and `loombench`.
- **Gaps:** no README, no site, no tests, no CI, no releases. This is the least verifiable addition in the set.

## 84. cm-livive-net

**Live:** none (no CNAME, no Pages). **Created** 2026-12-04T04:33Z.

"Cafe Marte" — a supervised multi-agent corpus-synthesis host. A Hypervisor frames scope and spawns Coordinators; Coordinators spawn bounded Authors and independent Reviewers to invent fictional document corpora (Cafe Marte on Mars; an Aurelia library and city hall) for RAG testing. Facts are deliberately non-Earth so pretrained models cannot answer from memory.

- **Evidence:** nested Merkle release seals — `releases/cafe-marte-v1` (42 files, 561,229 B, Merkle root `6d3f8061…`, seal `7e971bf7…`) and `releases/aurelia-civic-v1` (98 files, 1,615,109 B, root `51ee19b2…`, seal `63090c44…`), with annotated tags; `scripts/release_seal.py verify`. A 65-cell `Query × Capability` matrix with 60 page-verified cells; G0–G6 gates. `AGENTS.md` has 13 binding rules, seat gates G0a/G0b, and "frame, don't fill."
- **Helix:** Extends **governance / AGENTS.md** and is the corpus-production engine for the document-corpus line; the host counterpart to `rag-data-synthesizer` (inferred).
- **Gaps:** known v1 defects recorded (M-06 duplicated evaluation legend; 139 shared 8-grams of boilerplate similarity vs Cafe Marte). No Pages.

## 85. lodolite-livive-net

**Live:** `lodolite.livive.net` (CNAME + Pages; raw-WASM demo). **Created** 2026-12-04T06:57Z.

A deterministic, zero-allocation `#![no_std]` simulation of a 256-core (16×16) weight-stationary systolic NPU at 500 MHz (0.256 TOPS), with cycle-accurate INT8 wavefront, utilization, and quantization inspection. It doubles as the accelerator target for the Tiny 2.1 transformer.

- **Evidence:** `tests/{bit_exact,streaming,shadow,mesh}.rs`; every benchmark validates against a naive scalar `i32` reference and asserts exact cycle tuples before timing. `docs/TINY_BENCHMARK_RESULTS.md`: token identity 22/22 and 128/128 accelerator-vs-CPU; answer accuracy 22/22; Q9 cycle tuples for batch 1/22/128 = **824 / 1,328 / 3,872** exact. `make web-check` verifies committed WASM is byte-identical. Tags `tiny-m1`…`tiny-m3`.
- **Helix:** **NEW MOTIF** — deterministic systolic-NPU / INT8 accelerator emulation. Shares the no_std + byte-identical-WASM discipline of WEFT-LOOM but is a genuinely new subject. Feeds `llw` and `arm-js`.
- **Gaps:** deviations listed in `docs/DECISIONS.md`; no GitHub releases (tags only).

## 86. cp-livive-net

**Live:** README points to `https://cp.livive.net` (custom deploy behind nginx); GitHub Pages is enabled at `http://lok.livive.net/cp-livive-net/` as a build report. No repo CNAME. **Created** 2026-12-04T21:41Z.

A three-role (Admin / Technician / Customer) client portal and field-service manager around a single Job record: shared messaging, quotes, invoices in integer cents, and role-gated routes.

- **Evidence:** Pytest + httpx E2E boots a throwaway backend on a temp SQLite DB, polls `/health`, runs `test_lifecycle.py` (signup → job → message → quote → approve → assign) and `test_security.py` (auth/validation/CSRF/RBAC negatives); CI adds Playwright screenshots and a Markdown/HTML/PDF report. Conventions documented: HttpOnly `sid` cookie, `X-Requested-With` CSRF, ISO-8601 UTC, integer-cent money.
- **Helix:** **NEW MOTIF** — full-stack business-ops SaaS/portal. Less research-flavored than the SM/WASM line; the "real product" branch.
- **Gaps:** no determinism hashes, no tags/releases; no repo CNAME (app domain is external).

## 87. llw-livive-net

**Live:** `llw.livive.net` (CNAME + Pages, `build_type: workflow`). **Created** 2026-12-05T08:08Z.

LodaLiteWeb: a deterministic, inspectable text-browser "appliance" implemented as a `#![no_std]` Rust state machine that emits its own manifest/contract, screen, help, manual, policy, report, and provenance. The JS host reads the declared shape and drives it with semantic action IDs; Rust owns layout, timing, policy, and output.

- **Evidence:** `CONCEPTS.md` — 18 Rust core tests + 2 snapshot tests; viewer 6/6 exact; ABI 16; Wasm ~279 KiB; guest memory ~1.56 MiB; integer logical clock (1000/60/10/1 Hz); contract fingerprint = FNV-1a over the contract projection; build provenance records git commit/tree/dirty, rustc, cargo, target, features, build ID. `V8_APPLIANCE_SOW.md` WP1–WP5 marked implemented with file evidence (`telemetry.rs`, `storage.rs`, `heap.rs`, `gc.rs`, `engine.rs`). Tag `v0.0.1`.
- **Helix:** Strongly extends **wasm-fb / WEFT-LOOM** — self-describing no_std guest + JS host. Vendors `cp-livive-net`, `lodolite-livive-net`, and `wasm-fb-livive-net`; reuses cp screen snapshots as viewer content.
- **Gaps:** ECMAScript engine still deferred.

## 88. arm-js (fork)

**Live:** none (legacy local demo on port 8181). **Fork created** 2026-12-06T19:28Z; upstream `ozaki-r/arm-js` (2012, 283 stars), base commit `5afce12`.

A research fork of a JavaScript ARMv7-A / Versatile Express emulator that boots Linux 3.10.29 + busybox. The local additions are a Node headless UART harness, a Rust `#![no_std]` 9P2000.u engine + WASM bridge, a host-directory `/v9fs` share over virtio-9p, and automated evaluation.

- **Evidence:** `docs/status.md` — headless boot to `~ #`; Rust 9P `cargo test` 11 passed; wasm selftest 15 checks; automated eval 22 tests (20 pass, 2 skipped), 45/45 guest checks; guest writes of 2 KiB / 10 KiB / **1 MiB** verified byte-for-byte. Tags `checkpoint-2026-12-06`, `handoff-2026-12-06`. Documented fixes: virtio descriptor-chain layout; SP804 timer corrected 100 kHz → 1 MHz.
- **Helix:** Extends **wasm-fb / WEFT-LOOM** (host/guest boundary) and **split-compute** (JS front end + Rust compute). Vendors `tiny-rs`, `lodolite`, `wasm-fb`, and `jpeckenpaugh.github.io`. Adjacent to lodolite and tiny-rs as a determinism/time/entropy probe.
- **Gaps:** only local deltas are authored; upstream remains intact. Known issues recorded (KI-1 `sleep`/`MCR p1`, KI-8 large-file `tail` on `/v9fs`, KI-4 browser File System API removed). The proposed ARMv6 + Linux 3.10 Rust initiative has not passed its M0 oracle gate. No Pages.

## 89. seekdepth-game (older, newly indexed)

**Live:** `sd.livive.net` (CNAME + Pages). **Created** 2025-12-22; **revived** 2026-12-02.

A 3D cascade puzzle inspired by Minesweeper: rotate a cube, select and clear contiguous runs, multiplier cells, a crumble mechanic, and 1-player AI / 2-player / demo modes. The original Python/Kivy desktop build is retained only as a rules reference; the shipped product is a Three.js + TypeScript/Vite SPA.

- **Evidence:** `web/tests/{model,session,tutorial}.test.ts` — AGENTS.md states 18 vitest cases; `npm run smoke` (headless Chrome: title → rules → game → clear → rotate → x-ray) and `npm run playthrough` (full game, replay, tutorial, AI, mobile); `py_compile` gate over the Kivy modules.
- **Helix:** Extends the **mines** motif into 3D and turn-based cascade play. No Rust/WASM core.
- **Gaps:** `web/docs/game-design.md` records a measured crumble problem and unimplemented staged mechanics (P1–P4). No tags/releases.

## 90. lumentera (older, newly indexed)

**Live:** `lum.livive.net` (CNAME + Pages). **Created** 2026-05-15; **revived** 2026-12-02.

A four-world elemental-restoration platformer (Earth / Water / Air / Fire), each world with a native hero and element-gated ability, tier-based progression, enemies, pipes, collectible spores, and procedural audio. The Pygame build is the reference; a Rust/WASM spike tests a deterministic guest + JS hypervisor.

- **Evidence:** `py_compile` over eight modules; `tools/parity_harness.py` records a browser trace, replays it natively, and asserts an identical state hash — last run matched at **`335baae6` over 163 ticks**; record/replay reports `REPLAY MATCH`; two 1,200-tick replays produce identical hashes. CI size gates: `guest.wasm` **57.4 KiB** against a 200 KB ceiling; four atlases ~3.96 MiB against 6 MB; 60 fps.
- **Helix:** **NEW MOTIF** for the game; the Rust/WASM spike extends **wasm-fb / WEFT-LOOM** (deterministic guest + JS host, fixed 60 Hz, state-hash parity).
- **Gaps:** no tags/releases.

---

# 2. Updates to Existing / Referenced Projects

Five indexed repos received pushes in the window. No indexed repo was renamed or archived. Every one of the 80 corpus names still exists.

| # | Repository | Window Commits | Date Range (UTC) | Headline |
|---|---|---|---|---|
| 06 | jpeckenpaugh.github.io | 32 | 12-02T14:54 → 12-03T08:28 | Playable Rust terminal port + quest chain; moved to `lok.livive.net` |
| 49 | www-livive-net | 8 (2 no-op) | 12-02T11:52 → 12-03T05:32 | Catalog 61 → 73 projects, live 49 → 61, featured 12 → 18 |
| 53 | chtbx-livive-net | 1 | 12-01T01:25 | Four-voice demo (Jarad, Einstein, Carbon, Astra) |
| 74 | cupcake-livive-net | 1 | 12-03T04:15 | CNAME only — `cupcake.livive.net` (chore) |
| 78 | tiny-rs-livive-net | 1 | 12-04T09:09 | Front page becomes DOS-vs-Rust A/B benchmark lab |

## #06 jpeckenpaugh.github.io

Dormant since 2026-06-13, then 32 commits in ~18 hours. It now ships a real, playable Rust terminal port — `rust/src/{main,world,battle,canvas,data,sky,ground,houses,horizon,props,depth}.rs` — with quest chain 01a–01d (staff-or-club choice, mushroom recruitment, temple fusion, stat allocation), shop/gear/healer, journal, and HP/MP persistence. Python↔Rust parity tooling (`capture_rust.py`, `terrain_diff.py`, `horizon_diff.py`, `actor_diff.py`) and dated capture sets under `reports/` accompany it. `docs/CNAME` = `lok.livive.net` was added, so the repo now serves as the user site; the underlying `docs/` site content was otherwise unchanged.

**Role impact:** extends. Still the OO restart, now also a shipped Rust terminal port. Fairer one-liner: "Lokarta RPG rebuild — Python OO skeleton plus a playable Rust terminal parity port, published at lok.livive.net."

## #49 www-livive-net

The generated hub grew from **61 → 73 projects**, **49 → 61 live**, **12 → 18 featured**; 12 project keys added, none removed. New pages: `cupcake, kpi, pri, rj, theseus, tiny-rs, tool-ops, vt, wwyd, lumentera, seekdepth, lokarta-classic`. Cupcake's canonical and Play links were re-pointed to `https://cupcake.livive.net/`. `status.json` at 2026-12-03T05:30:38Z reports 61/61 live OK, 0 down.

**Verified directly:** `projects.json` now reads `count: 73`, `live_count: 61`, `featured_count: 18`, `health.status: ok`.

**Role impact:** extends only — still generated.

## #53 chtbx-livive-net

One commit, +626/−5 across 21 files: a four-voice demo page plus MP3s (`jarad.mp3` 69,164 B; `einstein.mp3` 74,540 B; `carbon.mp3` 87,212 B; `astra.mp3` 75,500 B), new reference prints (`refs/einstein/einstein-1943.wav`, `refs/carbon_f.wav`, `refs/voices/astra/ref-long.wav` + `profile.json`), `fetch_tts_refs.py`, `render_voice_demos.py`, and span manifests. `gen.py` gained a −1 dBFS peak ceiling.

**Role impact:** extends. Single-voice (Jarad) → four-voice comparison including historical/fictional personas.

## #74 cupcake-livive-net

One commit, +1/−0: `Create CNAME` = `cupcake.livive.net`. No code, theme, or README change.

**Role impact:** none. Deployment-only; no features. Stated plainly rather than inflated.

## #78 tiny-rs-livive-net

Front page replaced by a DOS-vs-Rust A/B lab: original `TINY.EXE 0 /P` under FreeDOS/v86 against the no_std Rust/WASM port, with scenario selection, live state/metric views, a 22-scenario ledger, CSV export, and vendored Chart.js 4.4.7. New artifacts: `tiny.wasm` 396,776 B; `v86/freedos722-tiny-p.img` 737,280 B; `scenarios.json`; `ab.js` (1,451 lines).

**Model unchanged:** still TINY 2.1, 367k params, 380 KB, `dos/TINY.BIN` 381,808 B. No version bump — the new work is the comparison harness.

## Referenced Surfaces

- **`backend-livive-net`** (private, cited as the source of the www hub): pushed 2026-12-03T16:58Z. Contents not inspected; the public `www-livive-net` regeneration is the observable result.
- **`wasm-fb-livive-net`** (#69): unchanged in this window. Last push 2026-11-30T13:53Z (before the cutoff); still **v0.3.3** (`web/registry.json` build-04, `v2/Cargo.toml` 0.3.3).
- **`jpeckenpaugh` profile README** (#60): unchanged since 2026-10-23.
- **`wasm-livive-net`** (#52 audit doc): unchanged since 2026-10-18.
- **`app.livive.net`** (#70): no longer reported by the Pages API. `app-livive-net` now serves from `http://lok.livive.net/app-livive-net/` with no `.cname`. Whether the DNS name still resolves was **not tested**; treat this as a surface change, not a confirmed takedown.
- **`lok.livive.net`**: the user-site host for `jpeckenpaugh.github.io` (CNAME added this window). Five Pages repos without their own CNAME are served under `lok.livive.net/<repo>/`; these are paths on one host, not separate subdomains.

---

# 3. Telemetry and Surface Detail

## Counting rules

- Repo universe: 90 public repos from `gh repo list --visibility public` (cross-checked against `gh api users/jpeckenpaugh` → `public_repos: 90`).
- "CNAME domain" = a `CNAME` file at repo root.
- "Pages domain" = `.cname` reported by `gh api repos/.../pages`.
- The two are not identical: 50 repos have CNAME files; 70 have Pages enabled; 15 livive hostnames appear only at the Pages-site level (`aom, c3pa, ch, driver, ea, gm, gp, hebrew, lk, lok, motion, nexttext, rag, vid, wasm-fb`).

## Why 41 became 63

The corpus counted **41** `*.livive.net` subdomains, apparently from CNAME files. A full CNAME-file sweep now yields **48** — exactly the 41 plus the seven new domains below. The Pages API additionally exposes **15** hostnames that were already configured at the snapshot but were not part of the corpus count (e.g. `aom.livive.net`, `nexttext.livive.net`, `hebrew.livive.net`, `gm.livive.net`). So:

- **Genuinely new since the snapshot: 7 hostnames.**
- **Measurement difference: 15 hostnames that predate it.**
- The defensible "current" figure is **63 livive hostnames via Pages**, or **48 via CNAME files**. Both are true under different rules; neither is a +22 expansion of work.

## The seven new custom domains

`cupcake.livive.net` (existing repo, new CNAME) · `theseus.livive.net` · `tool-ops.livive.net` · `lodolite.livive.net` · `llw.livive.net` · `sd.livive.net` · `lum.livive.net`.

## CNAME bookkeeping

44 (snapshot) + 7 (new) − 1 (`app.livive.net` no longer a CNAME) = **50**. Of the remaining 48 livive-labelled CNAME domains plus `seekdepth.org` and `seekdepth.net`, all 50 resolve to built Pages sites. No CNAME-without-Pages case exists.

---

# 4. Synthesis: What the Week Is Doing

**1. Revival is as prominent as invention.** Three dormant codebases reanimated in the same six days: `jpeckenpaugh.github.io` (idle since June), `seekdepth-game` (idle ~1 year), `lumentera` (idle ~6 months). The new work is not only additive; it is also re-entry into earlier strata.

**2. The WEFT-LOOM platform is hardening into an ecosystem.** #81, #85, #87, and #88 are not isolated repos — they mount earlier corpus repos as submodules: theseus vendors `mines-sm`/`cc`/`chtbx`; llw vendors `cp`/`lodolite`/`wasm-fb`; arm-js vendors `tiny-rs`/`lodolite`/`wasm-fb`/`jpeckenpaugh.github.io`. This is the corpus's "reflections" property operating at build level: later layers literally contain earlier ones.

**3. Governance is being externalized into services.** `tool-ops` turns approval gates, drift detection, and rollback into a running control plane; `cm` turns the seat hierarchy and gates into a corpus factory with Merkle-sealed releases. AGENTS.md is no longer only a document — it is becoming an executable substrate.

**4. The verification style is consistent, the subject matter is not.** Exact-cycle tuples (lodolite), state-hash parity (lumentera, theseus), byte-identical WASM (lodolite), nested Merkle seals (cm), JUnit evidence (tool-ops), machine-readable eval status (arm-js). Four genuinely new motifs appeared (systolic NPU, business-ops portal, agent correspondence/EKC, elemental platformer); the rest extend existing lines.

**5. Honesty holds.** Gaps are recorded rather than smoothed: tbb has no README; tool-ops lists unimplemented retry/revocation paths; arm-js lists its known issues and an unpassed oracle gate; cp has no repo CNAME; lodolite logs deviations. The "no vanity machines" rule survives the delta.

**Helix verdict:** no Act VII is declared. The window is continuous with Act VI — the same no_std/WEFT-LOOM spine, now consolidating and cross-mounting. If a new act is forming, the evidence points to the *tooling/governance layer* (`tool-ops`, `cm`, `llw`'s self-describing contract) rather than to a new game or model.

---

# 5. Method, Provenance, and Limits

**Performed:**
- Enumerated 175 repos (90 public, 85 private) via `gh repo list`; diffed names against the 80-row corpus index; all 80 names matched exactly.
- For 10 non-indexed repos: metadata, README, top-level/recursive tree, CNAME, Pages, up to 40 commits, tags, releases.
- For 5 indexed repos with `pushedAt > 2026-11-30T18:22:43Z`: commits since cutoff, per-commit diffstats, changed key files, tags/releases.
- For all 90 public repos: CNAME-file probe and Pages probe; distinct host set computed from both.
- Directly re-verified: `www-livive-net` project counts/health; `app-livive-net` Pages state; six Pages `.cname` values; fork flags.

**Not claimed:**
- Private repos were not inspected. 85 exist; only `backend-livive-net`'s last-push time is cited, because the corpus already names it.
- "Live domain" means configured in CNAME/Pages, **not** that an HTTP request returned 200. Only `www`'s own `status.json` reports runtime liveness (61/61).
- Test counts, accuracies, byte sizes, and hash values are **repository claims** read from committed files; they were not executed in this sweep.
- DNS resolution was not tested; the `app.livive.net` note is a Pages-API observation, not a resolution test.
- Commit-time and creation-time are GitHub's; timezone normalized to UTC. Two repos (`tbb`, and partly `seekdepth-game`/`lumentera`) show backdated/imported histories.

**Reproducibility:** raw probe output and per-track notes are in the working directory (`probe.tsv`, `probe.sh`, `A_new_projects.md`, `B_updates.md`, `C_surfaces.md`) from `gh` 2.106.1 authenticated as `jpeckenpaugh`.

**Scope statement:** This file is additive. `corpus_nov_30.md` remains the immutable baseline; future deltas should continue the index at #91.
