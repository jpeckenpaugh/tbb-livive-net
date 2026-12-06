# Research Notes — 2026-12-06 Delta

Raw evidence behind `corpus_dec_06.md` and `corpus_latest.md`. These are the working notes of three parallel research tracks, preserved unedited except for the `probe.sh` path fix described below. They are evidence, not polished documentation; the synthesized claims live in the corpus files.

## Files

| File | Track | Contents |
|---|---|---|
| `A_new_projects.md` | A | Per-repo research on the 10 public repos absent from the 80-repo baseline: metadata, README/tree, CNAME/Pages, commits, tags, verification evidence, helix placement, gaps. |
| `B_updates.md` | B | Delta for the 5 indexed repos with pushes after `2026-11-30T18:22:43Z`: commit lists, diffstats, changed files, artifacts. |
| `C_surfaces.md` | C | Telemetry recount across 90 public repos: Pages/CNAME probes, domain inventory, referenced-surface checks. |
| `probe.tsv` | C (raw) | 90 rows × 6 columns: repo, CNAME-file status, CNAME value, Pages status, Pages `html_url`, Pages `.cname`. |
| `probe.sh` | C (raw) | Script that regenerates `probe.tsv`. |
| `public_repos.txt` | C (input) | The 90 public repo names used by `probe.sh`. |

## Provenance

- Window: `2026-11-30T18:22:43Z` → `2026-12-06T20:02:19Z`.
- Tooling: `gh` 2.106.1, authenticated as `jpeckenpaugh`.
- Baseline: `corpus_nov_30.md` (80 repos, 2026-11-30).
- Method and limits are stated in `corpus_latest.md` §7.

The notes contain paths under `/private/var/folders/.../opencode/corpus-delta/`, the original agent working directory. `probe.sh` originally read a local `repos.json` manifest (175 repos, including 85 private names); that dependency was replaced with `public_repos.txt` so this directory contains no private repository names.

## Caveats

- **`live_kind` in `corpus.json` is derived from the index-table cell, not from a CNAME-file audit.** `cname` there means "a custom domain is named", not "a repo-root CNAME file exists". The authoritative CNAME-file count is in `probe.tsv` and `C_surfaces.md` (50 repos).
- Test counts, accuracy figures, byte sizes, and hashes in the notes are repository claims read from committed files; they were not executed.
- `app.livive.net` is recorded as a Pages-surface change. DNS resolution was not tested.
- Private repos were not inspected; only `backend-livive-net`'s last-push time is cited, because the baseline already names it.
