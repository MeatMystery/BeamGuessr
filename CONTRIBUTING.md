# Contributing to BeamGuessr

BeamGuessr welcomes reproducible bug reports, improvements to the game and contributions to the road collection and validation tools.

## Report a bug

[Open a bug report](../../issues/new?template=bug_report.yml) with the BeamGuessr, BeamNG.drive and BeamNG.Earth versions, operating system, reproduction steps, expected and actual behavior. Include relevant screenshots, BeamGuessr Debug output, `beamng.log` entries tagged `BeamGuessrMenu`/`BeamGuessr`, and Earth server output where appropriate. Remove account details, local paths and other private information before posting. Earth-only bugs should be reported to the Earth project.

For loading problems, distinguish a long but active load from a terminal failure and report the last readiness stage. For incorrect spawns, provide the source feature ID and coordinates after the round, if available. Avoid revealing active-round coordinates in normal player-facing UI.

## Develop locally

1. Fork or clone the repository and create a focused branch.
2. Install BeamNG.drive and BeamNG.Earth for integration tests. Use a separate development mod ZIP and remove older copies.
3. Use Python 3.11+ for tools, Node.js for JavaScript tests, and a Lua 5.4 shared library for the current Python-based Lua test harness.
4. Make the smallest relevant change, add regression coverage, and update documentation or changelog as appropriate.

The runtime template lives under `mod/`; `data/roads.csv` is the reviewed catalog. Do not hand-edit generated coordinate tables in a release ZIP. The current build tool is `tools/import_roads.py`; it validates the packaged Lua coordinates against the CSV and provenance before returning success. Never ZIP the empty runtime template directly for distribution. The importer regenerates the scoring table with tools/build_scoring.py from the bundled region bounds and checks that all playable regions have scoring parameters. the checked-in `data/state-tags.json` must match the road CSV hash. If the CSV changes, regenerate state tags and regional map bounds using `python tools/build_regions.py` with `basemap-data==2.0.0`, `pyshp` and `shapely>=2` installed before packaging. `tools/build_catalog.py` is a historical Earth-based builder and is retained for reference. To append a new collector export without replacing previous locations, run `python tools/append_roads.py data/roads.csv incoming.csv merged.csv`, review the reported counts, replace `data/roads.csv` with the validated output, regenerate the region indexes, then build the ZIP. Preserve merge provenance in `data/catalog-expansion.json` when applicable.

```sh
python3 tools/import_roads.py --output beamguessr-custom.zip
python3 tests/run.py
node tests/ui-test.js
node tests/debug-ui-test.js
node tests/benchmark-ui-test.js
node tests/menu-test.js
node tests/launch-view-test.js
python3 tests/catalog-test.py
python3 tests/hud-test.py beamguessr-custom.zip
```

The packaged Lua test currently uses a Unix temporary path:

```sh
unzip -p beamguessr-custom.zip lua/ge/extensions/beamGuessr.lua > /tmp/beamguessr_packaged.lua
python3 tests/run-package.py
```

On Windows use `py` in place of `python3` as appropriate; the shared-library and `/tmp` based test harnesses may require WSL or Linux. Offline mocks do not establish live compatibility. Collector development and tests are maintained in [BeamGuessr-Tools](https://github.com/MeatMystery/BeamGuessr-Tools).

## Live integration checklist

- Launch via More > BeamGuessr; confirm the clean HUD and menu return behavior.
- Start a game in a selected region; verify the splash, vehicle lock, readiness and timer.
- Test satellite/road maps, guess and temporary markers, scoring, timeouts and voluntary skips.
- Test terminal load failure recovery without consuming a round; confirm normal access is restored on cancel or finish.
- Check game and companion logs for new errors.

## Contribute geographic data

Use the [BeamGuessr-Tools](https://github.com/MeatMystery/BeamGuessr-Tools). Submit cumulative CSVs with full source feature IDs, geometry, dates and release identifiers; do not provide untraceable approximate road coordinates. The importer requires at least 500 points spanning all six regions and rejects duplicate coordinates and source features unless deduplication is requested. Explain any sampling bias and source changes. Follow [DATA_LICENSE.md](DATA_LICENSE.md).

## Pull requests

Describe the problem, change, tests run and any known limitations. Keep gameplay changes separate from large data imports if feasible. Do not commit local caches, logs, credentials, generated ZIPs or personal information. Disclose external code, its origin, exact revision and license; preserve existing notices. Only submit material you have the right to distribute under the project's applicable license. Software and data licensing are separate.

## Maintainer release checklist

- Verify applicable upstream attribution and license obligations.
- Update version strings, README, changelog, and catalog source release notices as appropriate.
- Build with the current importer, run offline tests, and perform a live smoke test.
- Include LICENSE, THIRD_PARTY_NOTICES.md and DATA_LICENSE.md in the distributed ZIP, along with the matching machine-readable road catalog and provenance. The importer packages these files automatically; verify their inclusion before publication.
- Tag the exact corresponding source commit and attach the installable ZIP to GitHub Releases. Mark development releases as prereleases where appropriate.
