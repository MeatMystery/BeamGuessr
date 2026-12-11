# BeamGuessr

**Drive. Explore. Find your location.**

BeamGuessr is a GeoGuessr-inspired single-player game mode for [BeamNG.drive](https://www.beamng.com/) and TecnaGamer's [BeamNG.Earth](https://github.com/TecnaGamer/BeamNG.Earth). Instead of looking around from a fixed point, you explore real-world geography in a vehicle, use your surroundings to work out where you are, and place a guess on a map.

With **224,659 road-based spawn locations worldwide**, BeamGuessr is as much about exploration and driving as it is about geography. Discover unfamiliar roads and landscapes, test your knowledge of a region, or challenge friends to play the same locations using a shared game seed.

![Exploring Crispiano, Italy, with a vehicle and the BeamGuessr guessing map](docs/screenshots/crispiano-italy.webp)

[Download the latest release](https://github.com/MeatMystery/BeamGuessr/releases/latest) · [Report a bug](https://github.com/MeatMystery/BeamGuessr/issues/new/choose) · [Full changelog](CHANGELOG.md)

**A major update since v0.2.39:** This release substantially expands BeamGuessr's features and geographic coverage while improving playability through faster loading, a more responsive interface, refined scoring, more configurable game rules, and clearer results. See [what's new](#whats-new-in-v030) for the full breakdown.

## Features

- **Worldwide and regional play:** Play worldwide, by continent, country or US state. Experimental regional options include California counties, Canadian provinces and territories, and UK constituent countries. Regions with fewer than 75 available spawns are also experimental.
- **Drive any vehicle:** Select your vehicle and configuration in the lobby. Explore highways, mountain passes, city streets, dirt roads and snowy terrain.
- **Five standard difficulties and Custom:** Practice has no time limit. Custom inherits the previously selected difficulty and allows you to adjust individual rules.
- **Interactive guessing map:** Satellite, road and border layers, temporary reference pins, regional framing and a compass to help orient yourself.
- **Region-scaled scoring:** Smaller regions require more precise guesses. Earn up to 5,000 points per round and review your score, distance error and gameplay time.
- **Return to start (experimental):** Press Home to return to the original spawn without restarting the round. Enabled by default in Practice, Easy and Normal; requires vehicle resets to be enabled in Custom.
- **Shareable game seeds:** Replay the same locations and rules, challenge friends or revisit memorable destinations. Copy coordinates from the final results.
- **Integrated tips and guidance:** A searchable compendium of 69 tips covering geographic clues, strategy, vehicles, mechanics, performance and exploration.
- **Loading and performance controls:** Improved loading readiness checks, configurable player release, and experimental pre-caching and early-release options. The optional BeamGuessr Debug app provides detailed diagnostics.

## Quick start

### Installation

1. Install [BeamNG.drive](https://www.beamng.com/) and follow the [BeamNG.Earth installation guide](https://github.com/TecnaGamer/BeamNG.Earth#install-and-play). Earth and its companion server are required.
2. Download the playable BeamGuessr ZIP from [Releases](https://github.com/MeatMystery/BeamGuessr/releases), not the source archive.
3. Close BeamNG.drive and place the ZIP directly in the active BeamNG user folder's `mods` directory. Do not extract it. Remove older BeamGuessr ZIPs when updating.
4. Launch BeamNG.drive through the Earth launcher. Make sure BeamGuessr is enabled in the mod manager and the Earth companion server is running.

An internet connection is required for normal gameplay. BeamNG.Earth streams geographic data on demand. Windows 11 is tested; Linux is not yet tested.

### Playing your first game

1. From the main menu, select **More > BeamGuessr**.
2. Choose a vehicle and configuration using the native vehicle selector. You can change these again in the lobby.
3. In the **Lobby**, choose a region and difficulty. United States / Easy is the default. Use **Play by specific region** to narrow the game geographically. Choose North America, then **America (USA)**, to reveal the US state selector.
4. Select **Start game**. The round timer remains stopped during loading. Enable **Confirm round start** if you prefer to begin each round manually once ready.
5. Explore and look for signs, road numbers, terrain, vegetation and other geographic clues. You are guessing where you started, not where you finish driving (unless you change the target in Custom).
6. Press **M** or **Make a guess** to open the map. Left-click to place your guess; right-click to place temporary reference pins. Press **Home** to return to your starting location when allowed.
7. Submit your guess, review the result and continue. After the last round, inspect individual locations, copy coordinates or the game seed, or start a new game.

If the menu entry is unavailable, load Earth through Freeroam and select **BeamGuessr (Clean HUD)** in HUD Apps. When updating, select the new layout instead of reusing a saved older one.

### Difficulty presets

Standard games have five rounds and unlimited driving distance. Time limits are per round. Vehicle resets between rounds are automatic; the recovery column refers to manual resets during a round.

| Difficulty | Time per round | Camera | Recovery | Return to start |
| --- | --- | --- | --- | --- |
| Practice | Unlimited | Freecam | Yes | Yes |
| Easy (default) | 25 min | Freecam | Yes | Yes |
| Normal | 15 min | Vehicle cameras | Yes | Yes |
| Hard | 10 min | Vehicle cameras | No | No |
| Expert | 5 min | First person only | No | No |
| Custom | Configurable | Configurable | Optional | Requires resets |

Custom inherits the settings of the previously selected difficulty. Adjust individual rules, including round count, driving limits, map options and the guess target. Return to start and its optional timer pause are experimental. Return to start requires vehicle resets to be enabled. The timer continues by default.

### Scoring

Each round is worth up to 5,000 points, or 25,000 points for a standard five-round game. Points depend on the distance from your guess to the target, not the difficulty, time taken or distance driven.

| Geographic scope | Full points within |
| --- | ---: |
| Worldwide | 10 km |
| Continent | 5 km |
| Country or US state | 1 km |
| Canadian province/territory or UK constituent country (experimental) | 1 km |
| California county (experimental) | 100 m |

The distance at which a guess earns zero points is also scaled to the region. Both thresholds are shown in the lobby. Scores from older releases are not directly comparable to current scores.

![Score versus guess error for five example regional scopes, plotted on a logarithmic distance axis](docs/graphics/scoring.svg)

The curves show the actual scoring model for worldwide, North America, America (USA), California, and Alameda County. The full-score plateau ends at the scope's perfect radius. Beyond it, scores decay nonlinearly to zero at that region's zero-point threshold (derived from its geographic extent and bounded by scope). The horizontal axis uses a logarithmic scale to make the county and global curves readable together. The actual score uses great-circle distance, rounds to an integer, and never awards 5,000 outside the perfect radius. See [the player guide](docs/player-guide.md) for details.

## What's new in v0.3.0

Changes since v0.2.39.

### Loading and performance

- Most location loads in recent testing are closer to **one minute**, compared with **3–5+ minutes** in earlier releases. Actual loading times vary by location, hardware and cache state.
- The default **Usable spawn** checkpoint releases the player when the local terrain and collision are usable, including roads without nearby traffic. Experimental release checkpoints provide additional control over loading behavior.
- Earlier lobby initialization and a dedicated readiness indicator allow game configuration while Earth prepares the world.
- Guessing-map tiles are prefetched during round loading. Decoded images are reused within each round and released at round transitions, while downloaded tiles remain cached on disk.
- Inter-round loading pauses physics and temporarily mutes audio where supported. Manual round-start confirmation is available without consuming gameplay time.
- Experimental next-round pre-caching is available and off by default.

### World coverage and regional play

- Expanded the catalog from **31,016 to 224,659** unique road locations, more than seven times the previous coverage, while retaining the original coordinates.
- Geographic selection includes countries across continents, all 50 US states and Washington, DC, plus experimental California counties, Canadian provinces and territories, and UK constituent countries.
- Regions with fewer than 75 available spawns are automatically labeled experimental.
- Expanded quick choices and hierarchical regional selectors include searchable lists, spawn counts, regional map framing and clear geographic scope indicators.
- Region-scaled scoring rewards precision appropriate to the size of the selected area, from worldwide games to individual counties.

### Gameplay and customization

- Experimental **Return to start** lets players revisit their original spawn using the HUD or Home key. Available by default in Practice, Easy and Normal, it requires vehicle recovery to be enabled. The round timer continues during a return unless the optional experimental timer pause is enabled in Custom. Players can submit a guess or skip an eligible round during the return.
- Standard difficulties allow unlimited driving distance. Custom inherits the selected difficulty and offers configurable round count, time, distance, camera, recovery, map and guess-target rules.
- A categorized in-game tip compendium and randomized loading tips provide advice on geographic clues, driving strategy, vehicle selection and troubleshooting.
- Compact shareable seeds store ordered spawn locations and gameplay rules for replaying games or competing with friends asynchronously.

### Maps, interface and results

- Satellite, road and offline border base maps are complemented by independent Borders and Roads & labels overlays, enabled by default.
- Regional map framing accounts for geographic boundaries, including regions crossing the antimeridian. Temporary reference pins, zoom, pan and Fit region support geographic exploration.
- A placed guess is automatically submitted when time expires. Round results include points, distance error, coordinates and elapsed gameplay time.
- Final results include total score, gameplay time, selectable round history, actual and guessed map markers, coordinate and seed copying, location revisiting and replay controls. A responsive two-column summary places the map beside scores and game actions on wider displays.
- The lobby, compact collapsible driving HUD and loading screens feature refined organization, clearer labels and integrated map controls. Clean, Debug and Benchmark HUD layouts include native driving gauges and the appropriate BeamGuessr apps.

### Diagnostics and reliability

- Loading reports capture readiness checkpoints, queue observations, timing and Lua heap samples. The Debug app provides copyable reports, cache-job handoff, readiness candidate timings, loading-stage observations and access to logs.
- The Benchmark app supports automated seeded games, stationary or AI-driving tests, independent guess randomness, configurable timing, cache comparison suites, repeated or rotated cases and reusable configurations. Reports and configuration codes can be exported for analysis.
- A read-only UI preview selector in BeamGuessr Debug displays sample lobby, loading, driving, guessing and results screens without starting a game.
- Expanded catalog validation, runtime compatibility, seed validation and teleport safeguards support the larger catalog and broader gameplay options. Optional resource-sampling tools are included in the source.

[Full changelog](CHANGELOG.md)

## Geographic coverage

![Bar chart of catalog locations by continent, with North America and Europe having the most locations](docs/graphics/coverage.svg)

Coverage is not uniform. A randomly chosen road is not necessarily representative of its country, and regions with fewer than 75 spawns are labeled experimental. The [coverage table](docs/region-coverage.md) provides exact counts and notes on approximate subdivision boundaries.

## Strategies and vehicle selection

- Look for road numbers, languages, distance signs, driving side, terrain and coastlines; combine clues rather than relying on procedurally generated architecture.
- Sports and race cars cover paved roads quickly but may struggle on rough terrain. Off-road vehicles trade highway performance and paved handling for traction and clearance. Rally and civilian cars can offer a useful balance.
- Use Practice in a familiar area to learn the game, then try broader or more precise regions. The in-game tip compendium offers additional advice.

## Frequently asked questions

**Is this multiplayer?** BeamGuessr is a single-player game mode. Share seeds to play the same ordered locations and rules independently.

**Can I revisit a location?** Yes. Copy coordinates or the completed seed from the results and use the seed replay controls or Earth's location tools outside a scored round.

**Why do some places look different from reality?** Earth generates scenery and roads from real-world data; it is not street-view photography. Geographic clues tend to be more dependable than architecture.

**Why does a short guess earn fewer points in a small region?** Scores are scaled to the selected geographic scope. The lobby displays the applicable thresholds.

## Known issues

- **Occasional long loads:** Some uncached or complex locations still take several minutes. Hardware, connection speed, location complexity, Earth settings and cache state all affect loading. The round timer does not run during ordinary round loading. Return to start uses round time unless experimental timer pausing is enabled.
- **Memory pressure:** Earth streams and unloads world objects through its own teleport and streaming logic. BeamGuessr releases its previous decoded map images at new rounds, but cannot force Earth’s RAM or VRAM to be reclaimed through a supported add-on API. Reduce Earth’s memory budget/detail or restart the game and server if necessary.
- **Vehicle stabilization:** Loading may occasionally stall at “Waiting for vehicle to stop.” This remains under investigation.
- **On-foot transitions:** If BeamGuessr cannot re-enter your previous vehicle automatically, enter a vehicle manually and retry.
- **World generation limitations:** Roads are not guaranteed to be drivable. Buildings are procedurally generated and may not accurately represent local architecture; signs and surfaces can also differ from reality.
- **Experimental subdivisions:** California counties use bundled county polygons; Canadian and UK subdivisions use approximate interior-area bounds with partial coverage. Some points may be misclassified. Unclassified locations remain in national pools.
- **Lobby responsiveness:** Earth initialization can still temporarily delay menu interaction on some systems.
- **Saved HUD layouts:** Custom or saved HUD layouts may require resizing or restoring the default Clean HUD to accommodate the results screen.

## Experimental features

- **Regional subdivisions:** California counties, Canadian provinces and territories, and UK constituent countries. Regions with fewer than 75 available spawns are also experimental. Coverage and classification are still being refined.
- **Return to start:** Enabled by default in Practice, Easy and Normal; requires vehicle resets to be enabled in Custom. The experimental Pause timer on return to start option is off by default. Earth’s teleport can reset vehicle damage; JBeam preservation is not yet supported.
- **Performance options:** Experimental early-release checkpoints (Road network ready, Local terrain ready, Ground ready and Custom checks) and next-round pre-caching. Pre-caching is off by default.
- **Unrestricted spawning:** Disabling road-only spawning in Custom samples worldwide coordinates, including locations outside the selected region and potentially undrivable areas.

## Media

![Round results in Wagga Wagga, Australia, with a satellite map, score, distance error and gameplay time beside a black sedan](docs/screenshots/wagga-wagga-round-results.webp)

![Two-column game summary with round scores, gameplay time and a satellite map of Hawaii overlooking Honolulu](docs/screenshots/hawaii-game-summary.webp)

![Sedan traveling along a city road in warm evening light](docs/screenshots/urban-evening.webp)

![Sedan on a wooded mountain road beneath utility lines](docs/screenshots/wooded-mountain-road.webp)

![Classic coupe on a snowy highway in golden sunset light](docs/screenshots/winter-highway.webp)

![Guessing map alongside traffic and utility lines at an urban intersection](docs/screenshots/urban-guessing.webp)

![Front view of a van beside a small-town street with snowy mountains](docs/screenshots/mountain-town-van-front.webp)

![Rear view of a van at a small-town intersection with mountains in the distance](docs/screenshots/mountain-town-van-rear.webp)

![Classic yellow coupe on a snowy road at sunset, with the BeamGuessr HUD](docs/screenshots/winter-sunset.webp)

![Maroon sedan on a lakeside road with mountains and trees](docs/screenshots/lakeside-road.webp)

![Sunset exploration overlooking a city](docs/screenshots/sunset.webp)

![Exploring a mountain road](docs/screenshots/exploration.webp)

![Satellite guessing map with road and boundary overlays](docs/screenshots/guessing.webp)

![Round results showing score, distance error and gameplay time](docs/screenshots/results.webp)

![Round loading screen](docs/screenshots/loading.webp)

## Performance and further information

Start with BeamNG.Earth's Medium quality preset and pre-caching Off. Keep road signs enabled, use an SSD for the cache and choose a vehicle appropriate for the terrain. Close unnecessary applications; restart BeamNG and Earth if long sessions become sluggish.

The reference test system is Windows 11, Intel Core i5-14400, NVIDIA RTX 3080 Ti (12 GB VRAM) and 32 GB RAM. This is a reference environment, not a minimum or recommended specification.

- [Player guide](docs/player-guide.md): Complete controls, regional coverage, difficulty, scoring, seeds, loading settings and performance tuning.
- [Region coverage](docs/region-coverage.md): Catalog statistics and boundary classifications.
- [Development and benchmarking](docs/development.md): Debug tools, profiler and benchmark workflows.
- [BeamGuessr-Tools](https://github.com/MeatMystery/BeamGuessr-Tools): Optional development utilities for collecting locations and analyzing performance; not required to play.
- [Contributing](CONTRIBUTING.md): Builds, testing and catalog imports.

For issues, include BeamGuessr, BeamNG.drive and Earth versions, reproduction steps and relevant screenshots or logs. The optional **BeamGuessr Debug** app provides detailed loading reports. Review logs for personal information before sharing. Report Earth-only issues to the [Earth project](https://github.com/TecnaGamer/BeamNG.Earth).

## Credits and licenses

- [BeamNG.drive](https://www.beamng.com/) — vehicle simulation and modding platform.
- TecnaGamer's [BeamNG.Earth](https://github.com/TecnaGamer/BeamNG.Earth) — BeamNG Earth world and map data streaming.
- [GeoGuessr](https://www.geoguessr.com/) — inspiration for the game format.
- [Overture Maps Foundation](https://overturemaps.org/attribution/) and [OpenStreetMap contributors](https://www.openstreetmap.org/copyright) — road data.
- [Natural Earth](https://www.naturalearthdata.com/about/terms-of-use/) and GMT/basemap-data — geographic boundaries.

BeamGuessr is an independent community project. Its software is licensed under the **GNU Affero General Public License v3.0 only (AGPL-3.0-only)**. You may use, modify and redistribute it under that license; distributed covered modifications must retain notices and provide corresponding source as required by the license. Modified versions supporting remote network interaction must offer corresponding source to those users as required by section 13. Matching release source is available alongside the mod in [Releases](https://github.com/MeatMystery/BeamGuessr/releases).

The road catalog is separately licensed under [ODbL 1.0](https://opendatacommons.org/licenses/odbl/1-0/). BeamNG.Earth is MIT-licensed. Natural Earth boundaries are public domain, and the bundled subdivision linework is LGPL-3.0-or-later. Preserve applicable upstream notices and data attribution. BeamNG.drive remains proprietary.

[Software license (AGPL-3.0-only)](LICENSE) · [Data license](DATA_LICENSE.md) · [Third-party notices](THIRD_PARTY_NOTICES.md) · [Changelog](CHANGELOG.md) · [Contributing](CONTRIBUTING.md)

### Development tools and AI disclosure

BeamGuessr is an independent project that I direct and maintain. Its design, development priorities and implementation decisions are my own. I use OpenAI's Codex through an institutional license provided by my university to assist with debugging, troubleshooting and maintaining project documentation.
