# Track C — Telemetry Recount + Referenced Surfaces

Generated: 2026-12-06 (local). Snapshot compared against `corpus_nov_30.md` (2026-11-30 13:22:43 -0500).

## Method (reproducible)

- Repo universe: `<workdir>/repos.json` (prebuilt manifest, 175 repos = 90 public + 85 private).
- Public list also cross-checked with `gh repo list jpeckenpaugh --visibility public --limit 200 --json name,isFork,isArchived` and `gh api users/jpeckenpaugh --jq .public_repos` → both return **90**.
- For each of the 90 public repos:
  - CNAME: `gh api repos/jpeckenpaugh/<name>/contents/CNAME -H "Accept: application/vnd.github.raw"` (HTTP 404 = no CNAME file).
  - Pages: `gh api repos/jpeckenpaugh/<name>/pages` (HTTP 404 = Pages not enabled); capture `.html_url` and `.cname`.
- Raw probe output: `<workdir>/probe.tsv` (6 columns: repo, cname_status, cname, pages_status, pages_html_url, pages_cname). Script: `<workdir>/probe.sh`.
- “livive subdomain” = a host ending in `.livive.net`; the label is the part before `.livive.net`. Distinct set computed as union of CNAME-file domains and Pages `.cname` values. Hosts (e.g. `lok.livive.net`) counted once even when shared by several repos.
- No CNAME/Pages call produced a non-404 error. `sd-langtutor.github.io` returned “This repository is empty. (HTTP 404)” for CNAME (empty repo, no CNAME); its Pages call returned 404 (not enabled). No guessing applied.

## 1. Public telemetry — corpus claim vs now

| Metric | Corpus (2026-11-30) | Now (2026-12-06) | Delta |
|---|---|---|---|
| Public repos | 80 (78 original + 2 forks) | **90 (87 original + 3 forks)** | **+10 (+9 orig, +1 fork)** |
| GitHub Pages enabled (`.pages` 200) | 63 | **70** | **+7** |
| CNAME files present | 44 | **50** | **+6** |
| Repos with any custom domain (CNAME file OR Pages `.cname`) | 44 | **65** | **+21** |
| Distinct `*.livive.net` subdomains (CNAME file ∪ Pages `.cname`) | 41 (+`wasm-fb` listed separately) | **63** | **+22** (or +21 excluding `wasm-fb`) |
| Distinct livive subdomains from **CNAME files only** | 41 | **48** | **+7** |
| Non-livive custom domains | seekdepth.org, seekdepth.net | **seekdepth.org, seekdepth.net** | 0 |

### CNAME-file inventory (50 repos; 48 livive + 2 non-livive)

```
EuchreGame                  euchre.livive.net
cc-livive-net               cc.livive.net
chk-livive-net              chk.livive.net
chs-livive-net              chs.livive.net
chtbx-livive-net            chtbx.livive.net
ckpe-livive-net             ckpe.livive.net
cupcake-livive-net          cupcake.livive.net
dgen-livive-net             dg-pp.livive.net
fourcast-livive-net         fourcast.livive.net
herons-fountain             fountain.livive.net
kor-livive-net              kor.livive.net
kpi-livive-net              kpi.livive.net
lexd-livive-net             lexd.livive.net
lexd-sl-src                 lexd-sl-src.livive.net
llw-livive-net              llw.livive.net
lodolite-livive-net         lodolite.livive.net
lumentera                   lum.livive.net
mines-livive-net            mines.livive.net
mines-sm                    mines-sm.livive.net
mo-lab-livive-net           mo-lab.livive.net
oblique-livive-net          oblique.livive.net
ocr-livive-net              ocr.livive.net
p2p-ttt                     p2p-ttt.livive.net
pp-livive-net               pp.livive.net
pri-livive-net              pri.livive.net
rasp-livive-net             rasp.livive.net
rigd-livive-net             rigd.livive.net
rj-livive-net               rj.livive.net
rl-livive-net               lunar.livive.net
seekdepth-game              sd.livive.net
seekdepth.org               seekdepth.org
sm3                         seekdepth.net
snap-cite-livive-net        sc.livive.net
snow-compliance-demo        compliance.livive.net
snow-cuad                   snow-cuad.livive.net
sprites-livive-net          sprites.livive.net
tc-livive-org               tc.livive.net
tech-livive-net             tech.livive.net
theseus-livive-net          theseus.livive.net
threat-sweep                t-sweep.livive.net
tiny-rs-livive-net          tiny.livive.net
tool-ops-livive-net         tool-ops.livive.net
trot-livive-net             trot.livive.net
vibe-hindi-language-tutor   hindi.livive.net
vibe-tic-tac-toe            v-ttt.livive.net
vt-livive-net               vt.livive.net
wasm-livive-net             wasm.livive.net
www-livive-net              www.livive.net (Pages html_url https://www.livive.net/)
wwyd-livive-net             wwyd.livive.net
yds-livive-net              yds.livive.net
```

### Pages enabled but **no CNAME file** (20 repos)

These have Pages `.cname` values set at the Pages-site level or inherit the user site’s custom domain:
`cp-livive-net, jpeckenpaugh.github.io, wasm-fb-livive-net, gemini-chess, c3pa-explorer, vid-factory, app-livive-net, rag-poc, gm-livive-net, driver-hub-prototype, nexttext, hebrew-language-tutor, robot-motion-studio, executive-assistant, ch, lokarta-v4, game-pending, aom, lokarta-v3, lokarta-v2`.

- 5 Pages sites report **no** `.cname` but are still served under `lok.livive.net/<repo>/`: `cp-livive-net, gemini-chess, app-livive-net, lokarta-v3, lokarta-v2`.
- `wasm-fb-livive-net` has Pages `.cname = wasm-fb.livive.net` but **no CNAME file** — same as at snapshot.
- `jpeckenpaugh.github.io` Pages url = `http://lok.livive.net/`, `.cname = lok.livive.net` → the user site now lives at **lok.livive.net** (new host label `lok`, distinct from `lk`).

### Ambiguous / noteworthy

- **`app.livive.net` appears to be gone as a surface.** `app-livive-net` has no CNAME file, and its Pages entry now reports `html_url = http://lok.livive.net/app-livive-net/` with empty `.cname`. It was listed in the corpus index as `app.livive.net`. Not counted in the 63 above.
- `cp-livive-net` has no CNAME file but Pages url `http://lok.livive.net/cp-livive-net/` (inherited `lok` host) — it is a live Pages deployment without its own subdomain.
- **homepageUrl is not a reliable signal**: of the 50 repos with CNAME files, **49 have empty `homepageUrl`** in `repos.json` (only `www-livive-net` has one). Of the 70 Pages repos, 69 have empty `homepageUrl`. CNAME/Pages is the source of truth.
- No repo has a CNAME file without Pages enabled (CNAME-but-no-Pages = 0).
- `dwarf` has a non-GitHub homepage (`https://hub.docker.com/r/levinteractive/dwarf/`) and no Pages/CNAME.

### Pages-enabled count = 70; not enabled (20)

`arm-js, cm-livive-net, tbb-livive-net, jpeckenpaugh, c3pa-sentence-label-parser, python_classes, docker-sql-lessons, fast-ttt, apertiasm-en-es, open-code-workflows, gemini_bootstrap, roblox-api-database, rag-data-synthesizer, qsbc, cde, ai_chat_distil_01, company-hub, sd-langtutor.github.io, lokarta, dwarf`.

## 2. New / non-indexed public repos (10) — surfaces

All 10 have `homepageUrl = ""` in `repos.json`.

| Repo | CNAME file | Pages | Pages html_url / cname |
|---|---|---|---|
| seekdepth-game | `sd.livive.net` | yes | `http://sd.livive.net/` / `sd.livive.net` |
| lumentera | `lum.livive.net` | yes | `http://lum.livive.net/` / `lum.livive.net` |
| theseus-livive-net | `theseus.livive.net` | yes | `http://theseus.livive.net/` / `theseus.livive.net` |
| tool-ops-livive-net | `tool-ops.livive.net` | yes | `http://tool-ops.livive.net/` / `tool-ops.livive.net` |
| lodolite-livive-net | `lodolite.livive.net` | yes | `http://lodolite.livive.net/` / `lodolite.livive.net` |
| llw-livive-net | `llw.livive.net` | yes | `http://llw.livive.net/` / `llw.livive.net` |
| cp-livive-net | none | yes | `http://lok.livive.net/cp-livive-net/` / (empty) |
| tbb-livive-net | none | no (404) | — |
| cm-livive-net | none | no (404) | — |
| arm-js | none | no (404) | — |

Created/pushed: seekdepth-game created 2025-12-22, lumentera 2026-05-15 (both predate the snapshot but were not in its public index — likely newly public or missed, **not** evidence of a rename); theseus 2026-12-02, tool-ops 2026-12-02, tbb 2026-12-03, cm 2026-12-04, lodolite 2026-12-04, cp 2026-12-04, llw 2026-12-05, arm-js 2026-12-06. `arm-js` is the only new fork.

### New livive labels

- **New CNAME-file domains (7)**: `cupcake, llw, lodolite, lum, sd, theseus, tool-ops`.
- **New Pages-level domains not in the known set (11)**: `aom, c3pa, ch, driver, ea, hebrew, lok, motion, nexttext, rag, vid` (plus `wasm-fb`, already known).
- **Removed label**: `app` (see above).
- All other 46 known labels still present except `app`.

## 3. Referenced surfaces (public side only)

### `www-livive-net` (public)
- Default branch `main`; pushed `2026-12-03T05:32:17Z` (after cutoff).
- **8 commits since 2026-11-30T18:22:43Z** (`gh api repos/jpeckenpaugh/www-livive-net/commits?since=2026-11-30T18:22:43Z`):
  - `f8651e9ad0` 2026-12-03T05:32:16Z chore(publish): move Cupcake to cupcake.livive.net
  - `172b5ca7fc` 2026-12-03T02:30:11Z chore(publish): add Tool Ops listing
  - `2dcadf2ff6` 2026-12-02T22:19:54Z chore: retrigger Pages deploy
  - `434981a163` 2026-12-02T22:19:05Z chore(publish): expand Lokarta Classic gallery
  - `b18a11aca0` 2026-12-02T21:05:53Z chore: retrigger Pages deploy
  - `6f150ed9b2` 2026-12-02T21:01:46Z chore(publish): add Lokarta (Classic)
  - `7b39f74605` 2026-12-02T20:18:12Z chore(publish): add December listings
  - `e55703361e` 2026-12-02T11:52:15Z Publish six new projects and refresh three demos
- It **does** reference new repos/domains. `projects.json` and `sitemap.xml` contain:
  - `lumentera` → `https://lum.livive.net/`
  - `seekdepth-game` → `https://sd.livive.net/`
  - `theseus-livive-net` → `https://theseus.livive.net/`
  - `tool-ops-livive-net` → `https://tool-ops.livive.net/`
  - `cupcake-livive-net` → `https://cupcake.livive.net/` (Cupcake was already in the corpus; domain now explicit)
- New tree paths: `p/{lumentera,seekdepth-game,theseus-livive-net,tool-ops-livive-net,cupcake-livive-net}/index.html`, plus previews/thumbnails for lumentera, seekdepth-game, theseus, tool-ops, cupcake.
- **Not referenced**: `lodolite-livive-net`, `llw-livive-net`, `tbb-livive-net`, `cm-livive-net`, `cp-livive-net`, `arm-js` (0 grep hits in `projects.json`; no `p/` dirs).

### `wasm-fb-livive-net` (public)
- Last push `2026-11-30T13:53:11Z` — **before** the 18:22:43Z cutoff. **0 commits since cutoff.**
- `web/registry.json`: `defaultBuild = build-04`, label `Build #4 · v0.3.3 (Chess + Checkers + 2P/LAN Broker)`, `version: v0.3.3`.
- `v2/Cargo.toml`: `version = "0.3.3"`.
- **Unchanged at v0.3.3** — no version bump since the corpus snapshot.

### `jpeckenpaugh/jpeckenpaugh` (profile README, corpus #60, public)
- Last push `2026-10-23T08:02:17Z`; updated `2026-10-23T08:02:21Z`.
- **0 commits since cutoff** → no change.

### `wasm-livive-net` (corpus #52, public)
- Last push `2026-10-18T13:36:48Z`; **0 commits since cutoff** → no change.

### `backend-livive-net`
- **Private** (`isPrivate: true`). Last pushed `2026-12-03T16:58:25Z` (updated `2026-11-10T00:37:33Z`). No contents inspected.

## 4. Renames / archives

- Archives: **none**. `repos.json` has `isArchived=false` for all 175; GitHub search `user:jpeckenpaugh archived:true` → `total_count = 0`; `gh repo list --visibility public` confirms 0 archived among the 90.
- Renames: **none detected**. All 80 corpus-index names still exist in the current 90-public set; the only differences are the 10 additions. No old name is missing.
- Public set matches manifest exactly (set diff empty; fork flags match: 3 forks = `arm-js`, `dwarf`, `tiny-rs-livive-net`).

## Bottom line deltas

1. Public repos: **80 → 90** (+9 originals, +1 fork).
2. GitHub Pages: **63 → 70** (+7).
3. CNAME files: **44 → 50** (+6 net; +7 new livive CNAMEs, no CNAME files removed; `app.livive.net` surface lost separately).
4. Distinct livive subdomains: **41 → 63** when Pages-level custom domains are included (+7 if counting CNAME files only, 41→48).
5. New domains: `cupcake, llw, lodolite, lum, sd, theseus, tool-ops` (CNAME files) and `aom, c3pa, ch, driver, ea, hebrew, lok, motion, nexttext, rag, vid` (Pages-level, not in known set). `app` no longer observed.
6. `www` published 8 commits and references lumentera/seekdepth-game/theseus/tool-ops/cupcake. `wasm-fb` still v0.3.3. Profile and `wasm-livive-net` untouched since cutoff. `backend-livive-net` private, last push 2026-12-03T16:58:25Z.
