# Contributing to BeamGuessr

BeamGuessr welcomes reproducible bug reports, improvements to the game and contributions to the road collection and validation tools.

## Report a bug

Open an issue with the BeamGuessr, BeamNG.drive and BeamNG.Earth versions, operating system, reproduction steps, expected and actual behavior. Include relevant screenshots, BeamGuessr Debug output, `beamng.log` entries tagged `BeamGuessrMenu`/`BeamGuessr`, and Earth server output where appropriate. Remove account details, local paths and other private information before posting. Earth-only bugs should be reported to the Earth project.

For loading problems, distinguish a long but active load from a terminal failure and report the last readiness stage. For incorrect spawns, provide the source feature ID and coordinates after the round, if available. Avoid revealing active-round coordinates in normal player-facing UI.

## Develop locally

1. Fork or clone the repository and create a focused branch.
2. Install BeamNG.drive and BeamNG.Earth for integration tests. Use a separate development mod ZIP and remove older copies.
3. Use Python 3.11+ for tools, Node.js for JavaScript tests, and a Lua 5.4 shared library for the current Python-based Lua test harness.
4. Make the smallest relevant change, add regression coverage, and update documentation or changelog as appropriate.

The runtime template lives under `mod/`; `data/roads.csv` is the reviewed catalog. Do not hand-edit generated coordinate tables in a release ZIP. The current build tool is `tools/import_roads.py`; `tools/build_catalog.py` is a historical Earth-based builder and is not the preferred v0.1.22 packaging route.

```sh
python3 tools/import_roads.py --output beamguessr-custom.zip
python3 tests/run.py
node tests/ui-test.js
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

On Windows use `py` in place of `python3` as appropriate; the shared-library and `/tmp` based test harnesses may require WSL or Linux. Offline mocks do not establish live compatibility. Run the collector's separate tests from `tools/road-collector`:

```sh
python3 -m unittest -v test_collector.py
```

## Live integration checklist

- Launch via More > BeamGuessr; confirm the clean HUD and menu return behavior.
- Start a game in a selected region; verify the splash, vehicle lock, readiness and timer.
- Test satellite/road maps, guess and temporary markers, scoring, timeouts and voluntary skips.
- Test terminal load failure recovery without consuming a round; confirm normal access is restored on cancel or finish.
- Check game and companion logs for new errors.

## Contribute geographic data

Use the [Road Collector](tools/road-collector/README.md). Submit cumulative CSVs with full source feature IDs, geometry, dates and release identifiers; do not provide untraceable approximate road coordinates. The importer requires at least 500 points spanning all six regions and rejects duplicate coordinates and source features unless deduplication is requested. Explain any sampling bias and source changes. Follow [DATA_LICENSE.md](DATA_LICENSE.md).

## Pull requests

Describe the problem, change, tests run and any known limitations. Keep gameplay changes separate from large data imports if feasible. Do not commit local caches, logs, credentials, generated ZIPs or personal information. Disclose external code, its origin, exact revision and license; preserve existing notices. Only submit material you have the right to distribute under the project's applicable license. Software and data licensing are separate.

## Maintainer release checklist

- Confirm the software licensing and provenance review documented in THIRD_PARTY_NOTICES.md is resolved.
- Update version strings, README, changelog, and catalog source release notices as appropriate.
- Build with the current importer, run offline tests, and perform a live smoke test.
- Include LICENSE, THIRD_PARTY_NOTICES.md and DATA_LICENSE.md in the distributed ZIP, along with the matching machine-readable road catalog and provenance. The current importer includes the catalog and a notice but does not automatically add all root legal files; add them to the release package or update the packaging step before publication.
- Tag the exact corresponding source commit and attach the installable ZIP to GitHub Releases. Mark development releases as prereleases where appropriate.
