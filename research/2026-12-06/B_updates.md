# Track B — Updates to indexed repos (window after 2026-11-30T18:22:43Z)

Scope: the 5 indexed repos with pushes after the corpus cutoff.
No repo below has any git tag or GitHub release (all `tags`/`releases` endpoints empty), so
there are **no new version numbers** from tags/releases. Any "version" references are in-file.

---

## #06 — jpeckenpaugh.github.io
**Corpus role:** "clean OO skeleton restart of lokarta"
**Window:** 32 commits, 2026-12-02T14:54:55Z → 2026-12-03T08:28:10Z.
Last pre-window commit was `a3bfbf62 2026-06-13 "wip"` — the repo was dormant ~5.5 months, then
had a 32-commit burst.

Substantive changes:
- **A real Rust terminal port was added**, not just planned. `29b49d41 "Add Rust terminal slice of the world_story build"` (13 files, +1877) created `rust/Cargo.toml`, `rust/Cargo.lock`, `rust/README.md`,
  `rust/src/{main,world,battle,canvas,data}.rs`. Subsequent commits build it out:
  `b7a965c8 "Rust scene machines: sky, road, houses, actors, HUD"` added `sky.rs`, `ground.rs`,
  `houses.rs`, `hud.rs`, `frame.rs`, `actors/{fairy,mushroom}.rs`; later `depth.rs`, `horizon.rs`, `props.rs`.
- **Quest content 01a–01d**: `7f71bfdd` staff-or-club choice, `0910c142` dialog follow-up,
  `2f20e64e` stat points/allocation screen, `c33058e6` recruit two mini mushrooms,
  `2d0831ac` fuse the mushrooms at the temple. Plus shop/gear/healer (`a8fb09d1`), journal
  (`12e55f41`), rest point + spells gated behind Mycostaff (`fc8a6441`), HP/MP persistence (`925329ea`).
- **Python↔Rust parity tooling and capture evidence**: `scripts/capture_rust.py`, `capture_tui.py`,
  `terrain_diff.py`, `horizon_diff.py`, `actor_diff.py`, `export_*_layout.py`; new `docs/compare/`
  static page; `reports/{terrain,horizon,actors,anchors}-2026-12-0{2,3}/` PNG/TXT capture sets and
  `reports/rust-gap-analysis.md`, `rust-scene-machines-plan.md`. These are generated report artifacts (inferred).
- **Deployment:** `a6859a26 "Create CNAME"` added `docs/CNAME` = `lok.livive.net` (14 B). Repo Pages is
  `main` / `/docs`, built, serving `lok.livive.net`. The `docs/` site content itself (Lokarta Web Demo,
  Pyodide/xterm, `build-time.txt` = 2026-03-09) was **not** changed this window — only the domain was added.
- Core Python skeleton largely untouched: root `README.md`, `docs/AGENTS.md`, `app/` did not appear in any
  window diff. Work landed in `rust/`, `scripts/`, `reports/`, `docs/data/`, and `travel_v01.py`.

Role impact: **extends/evolves.** Still the Lokarta OO restart, but now also ships a playable,
data-driven Rust terminal port with a quest chain and screenshot parity reports. A fairer one-liner:
"Lokarta RPG rebuild — Python OO skeleton plus a playable Rust terminal parity port, published at lok.livive.net."

New artifacts: domain `lok.livive.net`; no version bump; large report/capture corpus under `reports/`.

---

## #49 — www-livive-net
**Corpus role:** "generated public portfolio hub emitted by private backend-livive-net"
**Window:** 8 commits, 2026-12-02T11:52:15Z → 2026-12-03T05:32:16Z. (2 of the 8 are no-op
`chore: retrigger Pages deploy` commits, `2dcadf2f` and `b18a11ac`, total=0 — trivial.)

Substantive changes:
- **Catalog grew 61 → 73 projects, live 49 → 61, featured 12 → 18** (`projects.json`; measured at
  `e5570336^` vs HEAD). 12 keys added, none removed:
  `cupcake-livive-net, kpi-livive-net, lokarta-classic, lumentera, pri-livive-net, rj-livive-net,
  seekdepth-game, theseus-livive-net, tiny-rs-livive-net, tool-ops-livive-net, vt-livive-net, wwyd-livive-net`.
- `e5570336 "Publish six new projects and refresh three demos"` — new pages `p/{cupcake,pri,theseus,tiny-rs,vt,wwyd}-livive-net/`;
  refreshed `p/chtbx-livive-net/`, `p/kor-livive-net/`, `p/wasm-fb-livive-net/` (new previews/thumbs);
  added `previews/{...}.webm` + `.webp` + numbered PNGs for each.
- `7b39f746 "chore(publish): add December listings"` — new pages `p/{kpi,lumentera,rj,seekdepth}-...`;
  this is the "December listings" batch of game/app entries.
- `6f150ed9 "chore(publish): add Lokarta (Classic)"` — new `p/lokarta-classic/` (239 lines) + 7 previews
  + thumbnail; `434981a1 "expand Lokarta Classic gallery"` added PT/ES/legacy preview shots.
- `172b5ca7 "chore(publish): add Tool Ops listing"` — new `p/tool-ops-livive-net/` + previews.
- `f8651e9a "chore(publish): move Cupcake to cupcake.livive.net"` — rewrote Cupcake's canonical/
  `sameAs`, Play button, and episode link from `https://jpeckenpaugh.github.io/cupcake-livive-net/`
  to `https://cupcake.livive.net/`.
- `status.json` regenerated: `checked_at 2026-12-03T05:30:38Z`, `status ok`, `live_total 61`,
  `live_ok 61`, `live_down 0`.

Role impact: **extends only.** Still a generated hub; inventory and previews grew, plus one
project promoted to its own custom domain. No `README`/registry file changes beyond generated
`projects.json`, `previews.json`, `status.json`, `sitemap.xml`, `index.html` timestamp churn.

New artifacts: 12 new `p/<project>/` pages, 12 new thumbnail/preview sets, `tool-ops` and
`lokarta-classic` galleries. `www.livive.net` CNAME unchanged.

---

## #53 — chtbx-livive-net
**Corpus role:** "zero-shot voice cloning of Jarad's voice for hub audio"
**Window:** 1 commit, 2026-12-01T01:25:59Z, +626/−5 across 21 files.

Substantive changes:
- `fe74135d "feat(voices): add four-voice demo page and reference prints"` — body: "Add a root demo page
  for Jarad, Einstein, Gemini 4 Carbon, and GPT 6.2 Astra; render matching MP3s under `audio/voices/v1`;
  include the new reference prints, span manifests, and README documentation for span rendering."
- New committed audio artifacts `audio/voices/v1/` (MP3, mono 24 kHz):
  `jarad.mp3` 69,164 B · `einstein.mp3` 74,540 B · `carbon.mp3` 87,212 B · `astra.mp3` 75,500 B.
- New reference prints: `refs/einstein/einstein-1943.wav` (+ `1943-original.ogg`), `refs/carbon_f.wav`,
  `refs/voices/astra/ref-long.wav` + `refs/voices/astra/profile.json`, `refs/gpt-female.wav`.
  README documents lengths: Jarad 6.66 s, Einstein 10 s, Carbon 3.74 s, Astra 8.66 s (bootstrapped from 2.35 s).
- New code: `fetch_tts_refs.py` (247 lines, OpenAI/Gemini longer-reference fetch; keys via `.env.example`
  `OPENAI_API_KEY`, `GEMINI_API_KEY`), `render_voice_demos.py` (142 lines), `index.html` (4,429 B four-voice page).
  `gen.py` gained a −1 dBFS peak ceiling (6 lines) and `README.md` +127 lines.
- New span manifests: `spans/{astra,carbon,einstein}.txt`; README documents span-based batch rendering.
- CNAME `chtbx.livive.net` pre-existing (16 B), unchanged.

Role impact: **extends.** From single-voice (Jarad) cloning to a four-voice comparison page that also
includes derived historical/fictional personas. Same core Chatterbox pipeline.

New artifacts: 4 demo MP3s (sizes above), 3 span manifests, 3 new reference prints, Astra profile JSON.

---

## #74 — cupcake-livive-net
**Corpus role:** "offline 2048 Cupcakes, 6 themes"
**Window:** 1 commit, 2026-12-03T04:15:36Z, +1/−0, single file.

Substantive changes:
- `0c6483ed "Create CNAME"` — added `CNAME` = `cupcake.livive.net` (18 B). Nothing else. Repo Pages is now
  custom domain `cupcake.livive.net`, source `main` / `/`, built.
- No changes to `game.js`, `style.css`, `index.html`, `assets/`, or `README.md`; theme set unchanged.
- Trivial/chore: **yes** — this is a one-line deployment change. No new features, no version bump.

Role impact: **none.** The one-liner still holds; the repo just gained its own public hostname
(previously it was reachable under `jpeckenpaugh.github.io/cupcake-livive-net/`).

New artifacts: domain `cupcake.livive.net`.

---

## #78 — tiny-rs-livive-net
**Corpus role:** "TINY 2.1 367K-param 380KB INT8 DOS transformer ported to Rust/WASM"
**Window:** 1 commit, 2026-12-04T09:09:33Z, +2489/−104 across 11 files.

Substantive changes:
- `29f259ac "Add DOS vs Rust A/B lab as the homepage"` — body: a side-by-side lab running the original
  `TINY.EXE 0 /P` under FreeDOS/v86 against the `no_std` Rust/Wasm port, with scenario selection, live
  state-machine/metric views, a **22-scenario** ledger, CSV export, and Chart.js visualizations
  (speedup, throughput vs length, log-scale engine time).
- Homepage swapped: old `index.html` title was `Tiny 2.1 on v86 (FreeDOS)`; new title is
  `Tiny 2.1 · A/B Lab (DOS vs Rust)` with `<h1>Same 367K-parameter model. Two runtimes.</h1>`.
  The previous DOS demo moved to `dos.html` (same old title); `ab.html` is a `noindex` meta-refresh redirect to `/`.
- New build assets committed: `tiny.wasm` 396,776 B; `v86/freedos722-tiny-p.img` 737,280 B (plain-text
  FreeDOS boot image); `vendor/chart.umd.min.js` (Chart.js 4.4.7, MIT, vendored for offline use);
  `scenarios.json` (version 1, 22 scenarios, e.g. `capital-france`…`sky-color`); `ab.js` 1,451 lines; `ab.css`.
  `tools/make-plain-image.py` added to regenerate the boot image.
- **Model/version unchanged.** README still `# TINY 2.1`, "367,000 parameters: 4 layers, 96 wide",
  "8-bit weights (one scale per row), 380 KB in all"; `dos/TINY.BIN` still 381,808 B, `TINY.EXE` 53,604 B.
  No new model, no version bump — the new work is the comparison harness/UI.
- README +41 lines documenting the Browser pages and A/B lab build inputs. CNAME `tiny.livive.net` unchanged.

Role impact: **extends.** Same TINY 2.1 model and Rust/WASM port; the repo's front page is now an
instrumented A/B benchmark rather than just the DOS demo.

New artifacts: `tiny.wasm` (396,776 B), `v86/freedos722-tiny-p.img`, `scenarios.json`, `ab.*`, vendored Chart.js.

---

## Cross-repo observations
- Zero tags/releases in all five; nothing to report under "new version since Nov 30" elsewhere.
- Two deployment/domain consolidations this window: `cupcake.livive.net` (cupcake CNAME) and
  `lok.livive.net` (ghio `docs/CNAME`), plus www re-pointing Cupcake to its new domain.
- Only **cupcake** is chore-only (single-line CNAME). The other four are substantive.
- All five repos' Pages sites are built and live; no redirect/rename of the repos themselves.
