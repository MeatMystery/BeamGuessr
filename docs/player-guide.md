# Player guide

[Return to BeamGuessr](../README.md)

## Geographic regions

Choose a parent **Region** (United States, Worldwide, North America, Europe or another continent). The United States quick choice selects the entire country. To reveal the **US states** selector, choose **North America** under **Play by specific region**, then choose **America (USA)** from the country selector. The state selector defaults to **All states**. Worldwide and every continent offer a searchable country selector defaulting to **All countries**. Select one available country or state, or return to the whole region. Country lists use the existing catalog classifications; state options include postal abbreviations. The selected geographic scope and spawn count remain visible. The guessing map initially frames the selected area using public geographic bounds rather than mystery locations. Canadian provinces/territories and UK constituent countries are available as experimental, partial approximate subdivisions. California counties are experimental polygon-based subdivisions. When using Play by specific region, the continent remains highlighted while narrowing to a country or subdivision; quick choices are highlighted only when selected directly. Regions with fewer than 75 catalog spawns are automatically marked experimental.

| Region | Road spawn points |
| --- | ---: |
| Worldwide | 224,659 |
| Europe | 55,120 |
| North America | 56,771 |
| Asia | 42,892 |
| Africa | 27,650 |
| South America | 27,657 |
| Oceania | 14,569 |
| United States | 31,737 |
| United Kingdom | 3,486 |

Country counts are subsets of the worldwide catalog. Of the 31,737 US-tagged points, 31,691 are assigned to all 50 states and Washington, DC using county polygon containment (Basemap-data 2.0.0 / NOAA); 46 unmatched points remain in the national pool. European country choices use Natural Earth tags, including supported non-EU countries, Cyprus and Turkey. Some microstates lack catalog tags. See [region coverage](region-coverage.md). Geographic classification is approximate, and sampling is not uniform across regions.

Version 0.3.30d adds 193,643 unique locations while preserving every original coordinate and its classification. Explicit seeds from earlier releases remain compatible when their coordinates and rules are supported. Generated random or paired benchmark configurations may select different locations than in earlier versions, even with the same RNG value.

## Difficulty settings

Standard games have five rounds. Time limits apply per round; all standard modes allow unlimited driving distance. Higher difficulties restrict time, camera use and vehicle recovery. Scoring is scaled to the geographic scope; difficulty controls the gameplay rules, not the score formula.

| Difficulty | Time per round | Driving limit per round | Camera | Resets | Return to start |
| --- | ---: | ---: | --- | --- | --- |
| Practice | Unlimited | Unlimited | Freecam | Yes | Yes |
| Easy (default) | 25 min | Unlimited | Freecam | Yes | Yes |
| Normal | 15 min | Unlimited | Vehicle cameras | Yes | Yes |
| Hard | 10 min | Unlimited | Vehicle cameras | No | No |
| Expert | 5 min | Unlimited | First person only | No | No |
| Custom | Configurable | Configurable | Configurable | Optional | Requires resets |

Optional Custom driving limits and older seeds that specify a limit measure cumulative distance, not a radius or speed restriction. Reaching the limit locks the vehicle and disables recovery for the remainder of the round; the timer and guessing map remain available. Distances follow BeamNG's global metric/imperial preference and are rounded for display.

### Custom mode

Select a standard difficulty first, then choose Custom to retain its current rules and modify only the settings you want. Choosing another standard difficulty replaces those rules; selecting Custom again starts from that preset. Region and performance settings are retained.

Choose 1, 3, 5 or 10 rounds; 2, 5, 10, 15, 20 or 25 minutes per round or unlimited time; and a driving limit from the available presets (1–500 km or unlimited). Custom also controls camera restrictions, vehicle resets, Return to start (requires resets), guess target, map labels, temporary pins, starting map layer, loading splash, round skips and road-only spawning.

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

The lobby shows loading status without revealing the current geographic location. Configuration controls remain available while Earth initializes; Start Game becomes available as soon as the required readiness checks pass. The clean HUD includes the upper-center/right Precision Compass and upper-right driving messages and native tachometer, including in cockpit view but excludes geographic status and navigation apps, and normal Earth map access is restricted during rounds. These are casual gameplay restrictions, not tamper-proof anti-cheat measures.

## Scoring and results

Each round is worth up to 5,000 points (25,000 for five rounds). The score is based on great-circle distance from the guess to the target, normally the original spawn. Difficulty, elapsed time and distance driven do not directly affect points.

| Geographic scope | Full points within | Zero-point distance |
| --- | ---: | --- |
| Worldwide | 10 km | 4,000 km |
| Continent | 5 km | Half geographic span, bounded to 1,500–3,000 km |
| Country or US state | 1 km | Half geographic span, bounded to 20–2,000 km |
| Canadian province/territory or UK constituent country (experimental) | 1 km | Half geographic span, bounded to 20–2,000 km |
| California county (experimental) | 100 m | Half geographic span, bounded to 2–100 km |

Regional scoring uses the approximate geographic extent of the bundled map boundaries, not the secret spawn locations. Points decrease along the existing power-decay curve beyond the perfect-score radius and cannot round back up to 5,000. Scores may round to zero just before the zero-point distance. The lobby displays both thresholds for the chosen region. Existing seeds use the current scoring rules when replayed; prior scores are not directly comparable.

Final results show the total score, each round's points and distance error, and round and total gameplay time (excluding loading, start confirmation and between-round results). Select a point to inspect it or teleport there after scoring is complete. Use **Play again** for fresh locations with the same settings, **Copy current coords**, **Copy game seed**, or **Configure new game**.

A voluntary skip consumes a round and awards zero points. A detected random location-loading failure instead triggers a replacement without consuming a round. Seeded failures retry the same location to preserve replay consistency.

## Performance options

In the configuration lobby, open **Settings > Performance options (experimental)**. Hover over a setting (or focus it using the keyboard) for an explanation.

**Player release** controls when gameplay can begin. During transitions between rounds, physics stays paused until the vehicle is released (including manual confirmation). The runtime audio mixer is temporarily muted when supported and restored on release or cancellation. First-round loading allows four seconds of post-physics settling without requiring additional scenery readiness. Usable spawn can release without waiting for traffic when exact local terrain and surrounding collision are available. Custom traffic checks may take longer while physics is paused. Usable spawn is the default (formerly Traffic ready). Earlier options are experimental. Non-full modes can bypass Earth public readiness only when the internal destination anchor changes, no teleport or rebase is pending, and the intended pose and vehicle stability are verified.

| Checkpoint | What it waits for |
| --- | --- |
| Full scenery ready | Distant and local terrain, streaming queues and vehicle settling |
| Distant terrain ready | Earth distant terrain done, local detail and collision; remaining queues may continue |
| Usable spawn (default) | Spawn collision plus nearby traffic/parked cars, or exact local terrain and surrounding collision |
| Road network ready (experimental) | Local detail, collision and a navigation road within 60 m |
| Local terrain ready (experimental) | Exact terrain under the car and nearby collision |
| Ground ready (experimental) | Collision raycasts at spawn and four nearby points; other scenery may be incomplete |

Road and traffic observations are best-effort experimental proxies, not guarantees of safe driving. For the built-in early presets (not Custom checks), if a selected checkpoint cannot be observed, the normal full-readiness gate can release the vehicle instead. Traffic need not be enabled. No fixed grace period is required when local terrain and collision are verified. Independent readiness is currently available for ordinary round teleports with observable internal anchor commitment; the initial direct-launch handoff still follows its existing readiness path. After release, the profiler records public Earth readiness and drained streaming queues while the round remains active. These observations may reflect continued movement and streaming, not the original spawn alone. Earlier modes may expose incomplete roads or terrain; use caution. These controls are session-local, not inherited from game seeds; existing automated benchmark suites still use Full scenery.

Custom player release (experimental) is available under collapsed Performance options. Select any combination of surrounding collision, local detail, road network, traffic, distant terrain, clear streaming queues and Earth readiness. All selected checks must pass, with no automatic fallback. Destination confirmation, spawn collision and vehicle settling remain mandatory. Missing signals can prevent release; cancel and select a different mode if necessary. These settings are local, not part of game seeds.

**Loading diagnostics:** Off shows the standard single readiness bar and status. Simple shows key wall-clock checkpoint timings; Complex also shows individual readiness observations, streaming counts and stability. Both include Inspect scenery. These options are synchronized with the Debug app. Full profiler reports are collected in every mode. The bar represents observed readiness checks, not an estimate of remaining time.

Experimental next-round pre-caching starts only after the lobby or current round is playable and active scenery has settled. Off is the default. When enabled, the initial radius is 1 km with zero-second delay. Matching cache jobs continue through round results and destination loading, and are released when the round starts. Jobs are not required to finish before play; normal priority and the existing scenery safety gates remain unchanged.

| Mode | Behavior |
| --- | --- |
| Off (default) | No background caching |
| Medium | Download data for the next location |
| High | Download data and prebuild supported scenery |

Choose a 1, 2, 3 or 5 km radius and a 0, 5, 15 or 30 second delay. Earth prioritizes live scenery; speed improvements depend on hardware, connection and cache state. Starting a round does not require pre-caching to finish.

**Confirm round start** optionally waits for the Begin round button after scenery is ready. The timer stays stopped during loading and confirmation.

## Save and load seeds

**Save seed** in the configuration lobby generates a shareable code containing the game settings and ordered locations. **Load seed** applies an existing code. Random locations are the default; saving alone does not activate a seed. Changing game settings clears the loaded seed.

**Copy game seed** at the end exports the actual ordered spawn destinations played, including successful replacements. BG3 codes are compact, catalog-order-independent and checksummed; BG1 and BG2 imports remain supported. A typical five-round seed is 77 characters. Road seeds require matching coordinates in the installed catalog. Seeds do not store vehicles, progress, scores or cached terrain, and are not encrypted. Local cache mode, radius and delay are retained by default when loading a seed; check **Use cache settings from seed** to inherit them. They can also be adjusted afterward without changing locations. Benchmarks still apply their explicit cache overrides. Other gameplay configuration changes still invalidate the loaded seed.

## Road catalog and world generation

BeamNG.Earth makes BeamGuessr possible by streaming real-world geographic data and generating a drivable world in BeamNG.drive. BeamGuessr selects fixed road coordinates, manages the game rules and handles scoring. Terrain detail and accuracy are limited by the geographic data and Earth generation capabilities. Building placement and architectural styles are procedural and may differ substantially from reality. Road signage, vegetation and road surfaces may also differ from their real-world counterparts. The catalog uses [Overture Maps Transportation](https://docs.overturemaps.org/guides/transportation/) release `2026-11-18.0`, with coordinates sampled from road geometry and validated against recorded segments. Road geometry cannot guarantee that every generated surface will be drivable.

## Reference test system

| Component | Specification |
| --- | --- |
| OS | Windows 11 |
| CPU | Intel Core i5-14400 |
| GPU | NVIDIA GeForce RTX 3080 Ti (12 GB VRAM) |
| System memory | 32 GB RAM |

This is a reference test environment, not a minimum or recommended specification.

## Optimizing your experience

Start with BeamNG.Earth's Medium preset and BeamGuessr pre-caching Off. The following settings are documented in [BeamNG.Earth v1.11.2-beta](https://github.com/TecnaGamer/BeamNG.Earth/blob/v1.11.2-beta/README.md). Open the pause menu, select BeamNG.Earth, then Graphics or Performance. These are suggested starting points, not benchmark-validated profiles; adjust one setting at a time.

| Earth setting | Performance / smooth driving | More visual detail |
| --- | --- | --- |
| Quality preset | Medium | High, then tune individual options |
| Terrain detail | Low or Medium | High; avoid Extreme until tested |
| Ground | Generated | Aerial photos where available; downloads can delay loading |
| Ground photo | 1024 or 2048 | 4096 if VRAM and loading times permit |
| Ground grid | 2 m for lighter streaming | 1 m for finer road edges and small bumps |
| Tree density and draw distance | Reduce if driving stutters | Increase gradually |
| Building draw distance | Near or Normal | Far when resources permit |
| Road surface detail | Basic | Full for additional visual road wear |
| Distant traffic | Low or disabled | Increase only if performance permits |
| View distance | Modest fixed distance | Increase gradually toward the horizon |

**Drivability and clues:** Keep roads and the documented Road signs option enabled. Keep the bridge-loading slowdown enabled if available. The experimental Road steepness limit may improve grades on generated roads; test it separately, as non-default generation settings may cause new work and longer loads. Leave Winter and Wet roads enabled for realistic conditions, and choose suitable tires, clearance and a manageable vehicle. Neither visual road wear nor higher photo resolution guarantees better physical road accuracy.

**CPU and memory:** Keep the world server core count and core type on Auto initially. Full priority loading can improve destination preparation at the expense of other work. On the reference 32 GB system, sustained memory pressure was observed; consider testing a lower Earth Max RAM limit (for example, 12–16 GB), but expect cache eviction and potentially longer loads. This limit excludes BeamNG.drive itself. Keep Windows virtual memory system-managed, close unnecessary applications and use an SSD for the cache. Restart BeamNG and Earth if long sessions become sluggish; clearing persistent caches is unnecessary.

**Applying changes:** Ground photo size takes effect on the next level load. Ground type, grid size, server CPU settings and experimental generation options require a world server restart; restart after changing the memory limit to resize caches and worker pools. Make changes outside scored rounds. See the upstream guide for the exact behavior on your installed version. A faster connection alone cannot eliminate CPU-intensive world generation.


## Return to start (experimental)

Press Home or use the Return to start HUD button when the round rules permit vehicle resets and Return to start. The round timer continues while the vehicle returns to the original geographic spawn. By default BeamGuessr does not pause physics or freeze the vehicle during a return; Earth may still briefly interrupt simulation during the teleport. Enable **Pause timer on return to start (experimental)** in Custom to exclude this time. If time expires during a return, the round ends as soon as the return is ready. Earth’s teleport can reset the vehicle; full JBeam state preservation is not yet supported. Your accumulated driving distance, guess and reference pins are retained; the guessing HUD and map remain in place. You can edit pins, submit a guess, or skip the round during a return. Results appear immediately; the next round waits until Earth can accept a new teleport. The return status message disappears after at most seven seconds. Older seeds with Return to start enabled despite disabled resets are normalized to disable Return to start and its timer pause.

## Debugging loading

Select **BeamGuessr (Debug HUD)** in HUD Apps or add BeamGuessr Debug manually. Loading diagnostics can be Off, Simple or Complex. Inspect scenery makes the overlay translucent for testing, which may reveal the mystery location. The loading profiler records observed readiness signals and timing; these are not estimates of remaining loading time. See [development and benchmarking](development.md).

### Memory across rounds

Earth owns terrain, road, traffic and building streaming. BeamGuessr discards its previous round’s decoded guessing-map tiles when requesting the next destination, then prefetches the new starting map. Downloaded data remains cached on disk. Earth controls when its own memory and graphics resources are reclaimed; the add-on does not forcibly delete world objects. If memory pressure persists, reduce Earth’s memory budget or scenery detail and restart the game and server between sessions.
