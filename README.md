# BeamGuessr

**Drive. Explore. Find your location.**

BeamGuessr is a GeoGuessr-inspired single-player game mode for [BeamNG.drive](https://www.beamng.com/) and [BeamNG.Earth](https://github.com/TecnaGamer/BeamNG.Earth). Explore real-world geography in a vehicle, look for clues, and place your guess on a map.

The current version, **v0.2.39**, includes **31,016 road spawn locations** worldwide.

![Sunset exploration overlooking a city in BeamGuessr](docs/screenshots/sunset.webp)

[Download the latest release](https://github.com/MeatMystery/BeamGuessr/releases/latest) · [Report a bug](https://github.com/MeatMystery/BeamGuessr/issues/new/choose)

## Installation

**Platform compatibility:** Tested on Windows 11. Linux is currently untested.

**Internet connection:** Required for normal gameplay. BeamNG.Earth downloads elevation, imagery, roads and other geographic data on demand through its companion server. Cached areas may load without new downloads; connection speed, hardware and cache availability affect loading times.

1. Install BeamNG.drive and follow the [BeamNG.Earth installation guide](https://github.com/TecnaGamer/BeamNG.Earth#install-and-play). Earth is required; keep its companion server running while playing.
2. Download `beamguessr-0.2.39.zip` from [Releases](../../releases), rather than the source archive.
3. Close BeamNG.drive and place the ZIP in the active BeamNG user folder's `mods` directory. Do not extract it. Remove older BeamGuessr ZIPs when updating.
4. Launch BeamNG.drive through the Earth launcher and ensure BeamGuessr is enabled in the mod manager.

## Quick start and information

1. From the main menu, select **More > BeamGuessr**.
2. Choose a vehicle and configuration in the native Freeroam vehicle selector.
3. In the unscored configuration lobby, select a region, difficulty and any Custom or Performance options. The default is United States / Easy.
4. Press **Start game**. The first mystery location loads; the round starts only when scenery and vehicle readiness checks pass (and after confirmation, if enabled).
5. Explore and press **M** or **Make a guess** to open the map. Left-click to place your guess; right-click to add temporary reference pins.
6. Select **Submit guess**, review the result and continue to the next round. After the game, review all locations and scores, replay with the same settings or share the game seed.

### Quick tips

Expand Quick tips at the top of the configuration lobby to view gameplay guidance and GitHub support information. The section is collapsed by default.

- **Choose your vehicle accordingly.** Standard games spawn you on roads, but surfaces and conditions vary: pavement, gravel, dirt, snow, ice, rain and more.
- Look for road signs, language, driving side, road markings, terrain and vegetation. Buildings are procedurally generated, so architecture is a less reliable clue.
- Press **M** to open the guessing map; right-click to place temporary reference pins.
- Loading never consumes round time. At the driving limit, the vehicle locks but the timer continues.
- Unless Custom is set to Current vehicle location, guess where you originally spawned, not where you have driven.
- High background pre-caching is enabled by default. Reduce it or turn it off if gameplay suffers.

Configuration remains available while lobby scenery streams; Start game becomes available when readiness checks pass. The configuration lobby is not a scored round. The bottom HUD arrow expands or collapses the panel. Home is disabled during BeamGuessr sessions to prevent unintended navigation actions.

If the dedicated menu entry is unavailable, load BeamNG.Earth through Freeroam and select **BeamGuessr (Clean HUD)** in the HUD Apps layout selector.

## Reference test system

| Component | Specification |
| --- | --- |
| OS | Windows 11 |
| CPU | Intel Core i5-14400 series (exact variant unconfirmed) |
| GPU | NVIDIA GeForce RTX 3080 Ti (12 GB VRAM) |
| System memory | 32 GB RAM |

This is a reference test environment, not a minimum or recommended specification.

## Known issues

**Long location loads:** Uncached locations can take several minutes to become playable while BeamNG.Earth downloads data, builds terrain and completes spawn readiness checks. Long loads have been observed even on the reference test system above. Loading times vary with connection speed, hardware and cached scenery. The round timer remains stopped throughout loading.

**Vehicle stabilization hang:** Round loading may occasionally stall at “Waiting for vehicle to stop.” Under investigation.

![Round loading screen with scenery and spawn readiness checks](docs/screenshots/loading.webp)

For other known issues, workarounds and status updates, see [GitHub Issues](https://github.com/MeatMystery/BeamGuessr/issues). [Report a bug](https://github.com/MeatMystery/BeamGuessr/issues/new/choose) if it is not already listed.

## Media

![Exploring a mountain road](docs/screenshots/exploration.webp)

![Satellite guessing map with road and boundary overlays](docs/screenshots/guessing.webp)

![Round results showing score, distance error and gameplay time](docs/screenshots/results.webp)

## Geographic regions

Choose United States, Worldwide, North America, Europe or United Kingdom. Expand **More** for South America, Africa, Asia and Oceania.

| Region | Road spawn points |
| --- | ---: |
| Worldwide | 31,016 |
| Europe | 8,830 |
| North America | 7,664 |
| Asia | 4,881 |
| Africa | 3,813 |
| South America | 3,464 |
| Oceania | 2,364 |
| United States | 3,803 |
| United Kingdom | 612 |

Country counts are subsets of the worldwide catalog. Geographic classification is approximate, and sampling is not uniform across regions.

## Difficulty settings

Standard games have five rounds. Time and driving limits apply **per round**.

| Difficulty | Time per round | Driving limit per round | Camera | Resets |
| --- | ---: | ---: | --- | --- |
| Practice | Unlimited | Unlimited | Freecam | Yes |
| Easy (default) | 25 min | 57 km / 35 mi | Freecam | Yes |
| Normal | 15 min | 34 km / 21 mi | Vehicle cameras | Yes |
| Hard | 10 min | 23 km / 14 mi | Vehicle cameras | No |
| Expert | 5 min | 11 km / 7 mi | First person only | No |
| Custom | Configurable | Configurable | Optional | Optional |

Driving limits approximate sustained travel at 85 mph (136.8 km/h). They measure cumulative distance, not a radius or speed restriction. Reaching the limit locks the vehicle and disables recovery for the remainder of the round; the timer and guessing map remain available. Distances follow BeamNG's global metric/imperial preference and are rounded for display.

### Custom mode

Choose 1, 3, 5 or 10 rounds; 2, 5, 10, 15, 20 or 25 minutes per round or unlimited time; and a driving limit from the available presets (1–500 km or unlimited). Custom also controls camera restrictions, vehicle resets, guess target, map labels, temporary pins, starting map layer, loading splash, round skips and road-only spawning.

With road-only spawning disabled, experimental unrestricted games sample worldwide coordinates, including oceans and steep terrain, and ignore the region filter. These games may spawn in undrivable locations.

## Guessing map

| Control | Action |
| --- | --- |
| M | Open or close the guessing map |
| Left-click | Place or replace the scoring pin |
| Right-click | Place a temporary reference pin |
| Click and drag | Pan |
| Mouse wheel or + / − | Zoom |
| Clear guess | Remove the scoring pin |
| Undo temp / Clear temps | Remove reference pins |
| Submit guess | Score the round |

Select **Satellite**, **Roads** or **Borders** as the base map. Independent Borders and Roads & labels overlays are enabled by default. The Borders base works offline with Roads & labels disabled. Subdivision boundaries have incomplete worldwide coverage and are approximate. Switching layers preserves the viewport and pins.

Orange pins are guesses, blue pins are temporary references, and green pins mark actual locations after scoring. Orange dashed lines show guess errors on the results maps.

The clean HUD excludes geographic status and navigation apps, and normal Earth map access is restricted during rounds. These are casual gameplay restrictions, not tamper-proof anti-cheat measures.

## Scoring and results

Each round is worth up to 5,000 points (25,000 for five rounds). The score is based on great-circle distance from the guess to the target, normally the original spawn. Difficulty, elapsed time and distance driven do not directly affect points.

| Distance error | Points |
| ---: | ---: |
| Within 1 km | 5,000 |
| 100 km | 4,620 |
| 500 km | 3,285 |
| 1,000 km | 2,021 |
| 1,600 km | 1,000 |
| 2,000 km | 563 |
| 3,000 km | 63 |
| 4,000 km and beyond | 0 |

Between 1 and 4,000 km, points follow a smooth power-decay curve. Outside the perfect-score radius, points are capped at 4,999.

![Score versus distance error: 5,000 points within 1 km, 1,000 at 1,600 km and zero at 4,000 km.](docs/scoring.svg)

Final results show the total score, each round's points and distance error, and round and total gameplay time (excluding loading, start confirmation and between-round results). Select a point to inspect it or teleport there after scoring is complete. Use **Play again** for fresh locations with the same settings, **Copy current coords**, **Copy game seed**, or **Configure new game**.

A voluntary skip consumes a round and awards zero points. A detected random location-loading failure instead triggers a replacement without consuming a round. Seeded failures retry the same location to preserve replay consistency.

## Performance options

Next-round pre-caching starts only after the lobby or current round is playable and active scenery has settled. High is the default, with a 2 km radius and five-second delay.

| Mode | Behavior |
| --- | --- |
| Off | No background caching |
| Medium | Download data for the next location |
| High | Download data and prebuild supported scenery |

Choose a 1, 2, 3 or 5 km radius and a 0, 5, 15 or 30 second delay. Earth prioritizes live scenery; speed improvements depend on hardware, connection and cache state. Starting a round does not require pre-caching to finish.

**Confirm round start** optionally waits for the Begin round button after scenery is ready. The timer stays stopped during loading and confirmation.

## Save and load seeds

**Save seed** in the configuration lobby generates a shareable code containing the game settings and ordered locations. **Load seed** applies an existing code. Random locations are the default; saving alone does not activate a seed. Changing game settings clears the loaded seed.

**Copy game seed** at the end exports the actual ordered spawn destinations played, including successful replacements. BG3 codes are compact, catalog-order-independent and checksummed; BG1 and BG2 imports remain supported. A typical five-round seed is 77 characters. Road seeds require matching coordinates in the installed catalog. Seeds do not store vehicles, progress, scores or cached terrain, and are not encrypted.

## Road catalog and world generation

BeamNG.Earth supplies the streamed world. BeamGuessr selects fixed road coordinates, manages the game rules and handles scoring. The catalog uses [Overture Maps Transportation](https://docs.overturemaps.org/guides/transportation/) release `2026-11-18.0`, with coordinates sampled from road geometry and validated against recorded segments. Road geometry cannot guarantee that every generated surface will be drivable.

## Development utilities

The experimental anchor-generation and road-collection utilities are maintained separately in [BeamGuessr-Tools](https://github.com/MeatMystery/BeamGuessr-Tools). They are not required to play. See [CONTRIBUTING.md](CONTRIBUTING.md) for mod builds, tests and catalog imports.

## Troubleshooting and feedback

[Report a bug](../../issues/new?template=bug_report.yml) or [browse existing issues](../../issues). GitHub reports are public. For bug reports, include BeamGuessr, BeamNG.drive and Earth versions, reproduction steps and relevant screenshots or logs. The optional **BeamGuessr Debug** HUD app provides diagnostic output. Review logs for personal information before posting. Report Earth-only installation or world-generation problems to the [Earth project](https://github.com/TecnaGamer/BeamNG.Earth).

## Credits and licenses

- [BeamNG.drive](https://www.beamng.com/) — vehicle simulation and modding platform.
- [BeamNG.Earth](https://github.com/TecnaGamer/BeamNG.Earth) — streamed world and map infrastructure.
- [GeoGuessr](https://www.geoguessr.com/) — inspiration for the game format.
- [Overture Maps Foundation](https://overturemaps.org/attribution/) and [OpenStreetMap contributors](https://www.openstreetmap.org/copyright) — road data.
- [Natural Earth](https://www.naturalearthdata.com/about/terms-of-use/) and GMT/basemap-data — geographic boundaries.

BeamGuessr is an independent community project. Its software is licensed under the **GNU Affero General Public License v3.0 only (AGPL-3.0-only)**. You may use, modify and redistribute it under that license; distributed covered modifications must retain notices and provide corresponding source as required by the license. Modified versions supporting remote network interaction must offer corresponding source to those users as required by section 13. Matching release source is available alongside the mod in [Releases](../../releases).

The road catalog is separately licensed under [ODbL 1.0](https://opendatacommons.org/licenses/odbl/1-0/). BeamNG.Earth is MIT-licensed. Natural Earth boundaries are public domain, and the bundled subdivision linework is LGPL-3.0-or-later. Preserve applicable upstream notices and data attribution. BeamNG.drive remains proprietary.

[Software license (AGPL-3.0-only)](LICENSE) · [Data license](DATA_LICENSE.md) · [Third-party notices](THIRD_PARTY_NOTICES.md) · [Changelog](CHANGELOG.md) · [Contributing](CONTRIBUTING.md)

### Vehicle resets and HUD sizing

Each round requests a fresh vehicle reset before loading the destination, including Hard and Expert. Manual recovery restrictions apply during active gameplay. If an existing saved HUD layout remains narrow, resize the BeamGuessr app to 640 px using the UI Apps editor or restore the default BeamGuessr layout.
