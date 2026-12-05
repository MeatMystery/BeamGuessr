# BeamGuessr

**Drive. Explore. Find your location.**

BeamGuessr is a GeoGuessr-inspired single-player game mode for BeamNG.drive and BeamNG.Earth. Spawn somewhere in the real world, explore using a vehicle, and identify your location using the surrounding geography, roads, architecture, vegetation and signage.

## Installation

### 1. Install BeamNG.drive and BeamNG.Earth

You will need:

- An installed copy of [BeamNG.drive](https://store.steampowered.com/app/284160/BeamNGdrive/).
- **BeamNG.Earth, which is required to play BeamGuessr.** BeamGuessr is an independent add-on, not a standalone world map. BeamNG.Earth provides the streamed world, geographic positioning and map imagery.
- An internet connection and sufficient disk space for Earth's world-data cache.

If you are starting from scratch, install BeamNG.drive and launch it at least once. Then follow the BeamNG.Earth project's own setup instructions:

- [BeamNG.Earth project and installation instructions](https://github.com/TecnaGamer/BeamNG.Earth#install-and-play)
- [BeamNG.Earth downloads](https://github.com/TecnaGamer/BeamNG.Earth/releases)

Download the appropriate Earth player launcher for your operating system. Run it with Steam open and follow its setup process. The packaged Earth launcher installs its game component, starts the companion world server and launches BeamNG.drive. Keep the companion server running while playing.

Before continuing, verify that you can enter **Freeroam > BeamNG.Earth** and load a location normally. Refer to the Earth project for its current game-version requirements and platform-specific instructions.

### 2. Install BeamGuessr

1. Download the installable `beamguessr-<version>.zip` from this repository's [Releases](../../releases) page. Do not download the automatically generated GitHub source archives or the BeamGuessr source package for normal gameplay.
2. Close BeamNG.drive.
3. Locate your active BeamNG user folder. If you are unsure where it is, use the game's launcher to open the user folder through its management tools.
4. Place the downloaded BeamGuessr ZIP in the user folder's `mods` directory. Create the directory if necessary. **Do not extract the ZIP.**
5. Remove any older BeamGuessr ZIPs from the same directory before installing an update. Keep BeamNG.Earth installed.
6. Start BeamNG.drive through the BeamNG.Earth launcher again. Ensure BeamGuessr is enabled in the game's mod manager.

A typical installation looks like this (the actual user-folder location depends on your BeamNG configuration):

```text
BeamNG user folder/
└── mods/
    ├── beamguessr-0.1.22.zip
    └── ...other installed mods
```

No additional Python installation, road collection utility, external map API key or development tools are needed specifically for playing BeamGuessr. Follow Earth's separate requirements for its own installation.

### 3. Launch and play

1. From the BeamNG main menu, select **More > BeamGuessr**.
2. Wait for Earth to initialize. The launcher loads the Earth level and applies the dedicated BeamGuessr HUD.
3. Choose a geographic region, then a difficulty. Normal is the default; select Custom to change individual settings.
4. Select **Start game**. Your first mystery location will load behind a splash screen.
5. Once the round begins, drive around and look for geographic clues.
6. Select **Make a guess**, navigate the guessing map, and left-click to place your guess pin. Right-click to place temporary reference pins when enabled.
7. Select **Submit guess** to see your actual location, distance error and points. Continue with **Next round** until the game is complete.

If the dedicated menu entry is unavailable, load BeamNG.Earth through Freeroam, then select **BeamGuessr (Clean HUD)** from the HUD Apps layout selector. Alternatively, add the BeamGuessr UI app manually; remove navigation and any other apps that expose your location if you use a custom layout.

## Known issues

### Long world-loading times

Some locations, especially previously uncached areas or places with complex road and terrain networks, can take several minutes to load. BeamNG.Earth downloads and generates real-world terrain and scenery on demand; a long wait is not necessarily a BeamGuessr error.

- The round timer does not run during loading, and the vehicle is held stationary while readiness checks complete.
- The loading screen reports the current stage, elapsed time and available streaming information. Its progress bar represents readiness checks, not the percentage of data downloaded.
- There is no automatic round-loading timeout. After three minutes, a slow-loading notice appears while the game continues waiting.
- If Earth reports a terminal location-loading failure, BeamGuessr attempts to select a replacement location without consuming the round. Slow but otherwise healthy loads are not automatically replaced.
- If loading appears to be permanently stalled, inspect the Earth companion-server output or cancel the game. Restart Earth if its server is no longer responding.

## About BeamGuessr

Rather than navigating a sequence of street-level photographs, players explore a streamed, drivable representation of Earth using BeamNG's vehicle simulation. Each round starts at a mystery location, and the challenge is to identify it by interpreting the environment around you.

The current release, **v0.1.22**, includes a catalog of **31,016 fixed road spawn coordinates** distributed across six geographic regions. It is a single-player experience; BeamMP is not required.

## Features

- Randomized road-based starts using a precompiled global spawn catalog.
- Worldwide, continental and selected country-specific games.
- Four standard difficulties and a configurable Custom mode.
- Time and cumulative driving-distance limits, with optional freecam.
- Distance-based scoring and individual round results.
- Satellite and road-map guessing layers with temporary reference markers.
- A dedicated main-menu launcher, clean HUD and location-concealing loading splash.
- Automatic recovery from detected location-loading failures.
- Optional in-game debug console for troubleshooting.
- Experimental unrestricted worldwide spawning in Custom mode.

## Geographic regions

Choose a region before selecting a difficulty. The five primary options are Worldwide, United States, North America, Europe and United Kingdom. Expand **More** to access South America, Africa, Asia and Oceania.

Europe refers to the geographic region rather than membership in the European Union. The United States and United Kingdom use approximate country-boundary classifications; continental pools use the collector's assigned regions.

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

Country totals are subsets of the worldwide catalog, not additional locations. The catalog is a curated collection rather than an exhaustive or uniformly distributed sample of every road on Earth. Europe and North America receive somewhat greater representation.

## Difficulty settings

All standard modes consist of five rounds, use road-based spawns, and score the guess against the original starting location.

| Difficulty | Time per round | Driving limit per round | Freecam | Maximum timed game length* |
| --- | ---: | ---: | --- | ---: |
| Beginner | Unlimited | Unlimited | Allowed | Unlimited |
| Easy | 10 minutes | 17 km | Disabled | 50 minutes |
| Normal (default) | 5 minutes | 8 km | Disabled | 25 minutes |
| Hard | 2 minutes | 3 km | Disabled | 10 minutes |
| Custom | Configurable | Configurable | Optional | Varies |

\*Excludes loading, results screens and time between rounds. A round may end earlier when the driving limit is reached or a guess is submitted.

The standard driving-distance caps are approximated using an average speed of 100 km/h, rounded to whole kilometers. They measure cumulative geographic travel rather than a radius from the starting point. Reaching either limit submits the current guess automatically. If no scoring pin has been placed, the round awards zero points.

Difficulty changes the amount of exploration available, not the scoring formula. Beginner is useful for casual exploration and learning geographic clues without a timer.

### Custom mode

Custom exposes the individual game settings while standard modes display a summary of their preset values.

| Setting | Options |
| --- | --- |
| Round count | 1, 3, 5 or 10 |
| Time per round | 2, 5 or 10 minutes; unlimited |
| Driving distance | Unlimited or 1, 2, 3, 5, 8, 10, 15, 17, 25, 50, 100, 250 or 500 km |
| Guess target | Starting location or current vehicle location |
| Freecam | Allowed or restricted to vehicle cameras |
| Country labels | Enable or disable the locally drawn country labels |
| Temporary map pins | Enable or disable reference markers |
| Initial map layer | Satellite imagery or roads |
| Loading splash | Hide or show scenery while loading |
| Round skips | Enable or disable voluntary skips |
| Spawn restriction | Cataloged road locations or experimental unrestricted global coordinates |

In **starting-location** mode, identify where you originally spawned, regardless of where you have driven. In **current-location** mode, identify where the vehicle is at the moment of submission. If the position is temporarily unavailable, the most recent valid vehicle position may be used.

Disabling locally drawn country labels does not necessarily remove labels already embedded in the road-map tiles.

> **Experimental unrestricted spawning:** Disabling the road restriction samples coordinates across the entire globe, including oceans and polar regions. It ignores the selected regional filter and can spawn the vehicle underwater, on steep terrain or in otherwise undrivable places. This option is intended for experimentation, not balanced competitive play.

## Guessing map and controls

The guessing map uses Earth's companion server and local tile cache. It is separate from Earth's normal navigation map and does not reveal the vehicle's actual coordinates before a round is scored.

| Control | Action |
| --- | --- |
| Left-click | Place or replace the scoring pin |
| Right-click | Place a temporary reference pin, if enabled |
| Click and drag | Pan the map |
| Mouse wheel or + / - | Zoom in or out |
| Satellite / Roads | Switch map layers |
| Clear guess | Remove the scoring pin |
| Undo temp / Clear temps | Remove reference pins without altering the guess |
| Submit guess | End the round and score the selected pin |

The satellite layer is the default. Both map layers retain available lower-resolution imagery while loading sharper tiles. If imagery is unavailable, local geographic boundaries provide an automatic fallback.

Switching layers preserves your map view and pins. The selected layer persists between rounds in a game.

- **Orange:** scoring pin; only this pin can be submitted.
- **Blue:** temporary reference pins; up to 30 per round when enabled, never counted toward the score.
- **Green:** actual scoring location, shown after the round ends.

### Location concealment and HUD

The dedicated **BeamGuessr (Clean HUD)** contains five apps:

| Position | App |
| --- | --- |
| Upper left | BeamGuessr |
| Lower left | Vehicle damage |
| Lower right | Tachometer, engine start/stop controls and forced-induction gauge |

Earth's location status, coordinate displays, navigation apps and other unnecessary overlays are excluded. Earth map entry points and the stock big-map entry points are guarded during loading and active rounds; access is restored when leaving the round. Restricted freecam attempts return the player to a vehicle camera.

These are gameplay restrictions for casual single-player use, not a tamper-proof anti-cheat system.

## Scoring and round results

A perfect guess is worth **5,000 points**. A standard five-round game has a maximum score of **25,000 points**. Custom games scale the maximum by the chosen number of rounds.

The distance between the scoring pin and the target is calculated using the great-circle distance over Earth's surface (the haversine formula). Points decay exponentially with distance:

```text
points = round(5000 × exp(-distance_km / 2000))
```

| Distance error | Points |
| ---: | ---: |
| 0 km | 5,000 |
| 100 km | 4,756 |
| 500 km | 3,894 |
| 1,000 km | 3,033 |
| 2,000 km | 1,839 |
| 5,000 km | 410 |
| 10,000 km | 34 |

Time, driving distance and difficulty do not directly affect the score. Round results display the actual location, submitted guess, distance error and earned points.

### Skipping and failed locations

A voluntary **Skip round (0 pts)** consumes the round, discards the guess pin, and awards no points. Skipping the final round ends the game. Skips can be disabled in Custom mode.

A detected loading failure is different: the game tries another location in the selected region without changing the round number, score or time allowance. Failed catalog points are excluded for the rest of the game. Up to three automatic replacements are attempted before manual retry or cancellation is offered. A failed load does not count as a skipped round.

## How the world and road catalog work

BeamGuessr does not generate Earth's world itself. BeamNG.Earth handles terrain, roads, imagery, buildings and geographic positioning through its companion server. BeamGuessr adds the game rules, spawn selection, interface and scoring.

### Static road coordinates

The current catalog is based on the [Overture Maps Transportation dataset](https://docs.overturemaps.org/guides/transportation/), release `2026-11-18.0`.

The separate BeamGuessr Road Collector uses geographic anchors as search centers, retrieves nearby mapped road geometry, and samples road centerlines. Its collection process filters known unsuitable road types and features, including pedestrian paths, bridges, tunnels and restricted roads. It records each coordinate alongside the road feature ID, source release and source segment geometry.

The expanded catalog was validated against its recorded road segments and deduplicated before packaging. This resulted in 31,016 points across 6,944 collection anchors. Source geometry checks do not guarantee a drivable surface or exact placement in every version of Earth's generated world.

At runtime:

1. Build and shuffle a pool of fixed coordinates matching the selected region.
2. Choose a coordinate and request a single teleport to that point.
3. Hold the vehicle while Earth loads the surrounding area.
4. Check world readiness, terrain streaming, nearby collision and spawn stability.
5. Release the vehicle and start the round timer once the readiness conditions are satisfied.

There is no random offset applied to road coordinates, no per-round online road query and no runtime search for a nearby road. Only a detected loading failure triggers replacement-location recovery. Earth still downloads and generates the surrounding world, which is why static coordinates do not eliminate world-loading delays.

## Troubleshooting and bug reports

Add the optional **BeamGuessr Debug** app from the HUD Apps editor if you need additional diagnostic information. It reports game state, teleport events, readiness checks, map integration and error messages. Its copy-log control allows you to include the output in a bug report.

When opening an issue, include the BeamGuessr, BeamNG.Earth and BeamNG.drive versions, your operating system, the steps to reproduce the problem and relevant logs or screenshots. For launcher failures, include `beamng.log` (particularly entries tagged `BeamGuessrMenu`). For world-generation failures, include the corresponding Earth companion-server messages if available. Review logs for personal information before publishing them.

For issues specifically involving Earth's installation, world server or terrain generation outside BeamGuessr, refer to the [BeamNG.Earth project](https://github.com/TecnaGamer/BeamNG.Earth).

## Development

The project is implemented using BeamNG's GE Lua extensions, HTML/CSS and JavaScript UI apps, a Vue main-menu integration and a Python catalog importer.

```text
mod/       BeamGuessr runtime, UI apps, menu integration and HUD layout
data/      Road catalog and geographic anchor data
tools/     Catalog validation and packaging utilities
tests/     Offline Lua, JavaScript and Python regression tests
```

### Importing an updated road catalog

The [Road Collector](tools/road-collector/README.md) is a separate development utility; it is not required to play. Use its full cumulative CSV export when building an updated mod. Importing replaces the existing catalog rather than appending to it.

From the repository root, run (Windows PowerShell):

```powershell
py tools/import_roads.py --csv "C:\path\to\beamguessr_roads.csv" --deduplicate --output beamguessr-custom.zip
```

On systems using the `python3` command, substitute it for `py`. The importer uses the Python standard library, validates coordinates against the recorded segment geometry, optionally removes duplicate points and feature IDs, assigns approximate country tags, and produces an installable ZIP. It requires at least 500 points spanning all six regions. No network requests are made during import.

To build from the catalog bundled in this repository:

```sh
python3 tools/import_roads.py --output beamguessr-custom.zip
```

Install the generated ZIP just like a release build. Do not install the source archive alongside it.

### Testing

The repository includes offline regression tests for scoring, region filtering, spawn selection, loading and recovery, map controls, menu registration and HUD structure. Run the following from the repository root after building the mod:

```sh
python3 tests/run.py
node tests/ui-test.js
node tests/menu-test.js
node tests/launch-view-test.js
python3 tests/catalog-test.py
python3 tests/hud-test.py beamguessr-custom.zip
```

The Lua test runner requires the Lua 5.4 shared library; the JavaScript tests require Node.js. The included package-level Lua test runner currently expects the packaged extension at `/tmp/beamguessr_packaged.lua`:

```sh
unzip -p beamguessr-custom.zip lua/ge/extensions/beamGuessr.lua > /tmp/beamguessr_packaged.lua
python3 tests/run-package.py
```

These tests simulate game interfaces and validate packaged assets. They are not a substitute for testing the mod in BeamNG.drive with a running Earth server. The expanded v0.1.22 catalog has passed offline validation, but compatibility across Earth and BeamNG releases is not guaranteed.

## Project status

BeamGuessr is under active development. The current focus is reliable single-player gameplay, geographic diversity, loading behavior, and a clean in-game experience. Suggestions, reproducible bug reports and contributions are welcome through the repository's issue tracker and pull requests.

## Credits and data attribution

- [BeamNG.drive](https://www.beamng.com/) — vehicle simulation and modding platform.
- [BeamNG.Earth](https://github.com/TecnaGamer/BeamNG.Earth), by TecnaGamer and contributors — streamed world generation, geographic positioning, and map-tile infrastructure.
- [GeoGuessr](https://www.geoguessr.com/) — inspiration for the geographic guessing format.
- [BeamMP](https://github.com/BeamMP/BeamMP) — reference for native main-menu integration.
- [Overture Maps Foundation](https://overturemaps.org/attribution/) and [OpenStreetMap contributors](https://www.openstreetmap.org/copyright) — transportation geometry used in the spawn catalog.
- [Natural Earth](https://www.naturalearthdata.com/about/terms-of-use/) — public-domain geographic boundaries used for country classification and offline mapping.

The Overture-derived road catalog is subject to the [Open Database License (ODbL) 1.0](https://opendatacommons.org/licenses/odbl/1-0/). Source data and provenance are included with the release; preserve the accompanying road catalog and notices when redistributing it. Online imagery and other world data are provided through Earth and remain subject to their respective providers' terms. Database licensing is separate from software licensing.

BeamGuessr is an independent community project and is not an official product of BeamNG, BeamNG.Earth or GeoGuessr. Names and trademarks belong to their respective owners.

## License and project documentation

- [Software license](LICENSE): proposed GNU AGPL v3.0 (AGPL-3.0-only), subject to maintainer approval before the first public release.
- [Geographic data license](DATA_LICENSE.md): ODbL 1.0 for the road database, with separate upstream data notices.
- [Third-party notices](THIRD_PARTY_NOTICES.md): upstream credits, licenses and outstanding provenance review.
- [Changelog](CHANGELOG.md): development history.
- [Contributing](CONTRIBUTING.md): development, reporting and release workflow.
- [Road Collector](tools/road-collector/README.md): standalone data collection utility.
