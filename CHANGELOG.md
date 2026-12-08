# Changelog

## Version naming

Public releases use `vMAJOR.MINOR.0` (for example, `v0.3.0`); ongoing development builds retain the incrementing patch number and append `d`, such as `v0.3.32d`. Earlier internal builds without the suffix are retained below as history. The public release ZIP is named `beamguessr.zip`; development packages retain their build number.

## v0.3.0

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

- Expanded the media gallery to 16 screenshots and two informational graphics.

## Development history for v0.3.0

### Development build 0.3.32d


- Hand off the configuration lobby as soon as native Freeroam is available, independently of Earth welcome readiness; gate Start until the destination is confirmed. Defer lobby deck construction until needed.
- Preserve the selected continent when narrowing through Play by specific region, rather than highlighting overlapping quick choices.
- Simplify the default spawn-loading status to Preparing spawn location.

### Development build 0.3.31d

- Add a read-only UI preview selector to BeamGuessr Debug, with eleven representative screens, sample results, offline maps and a persistent phase switcher/exit control. Previews are lobby-only and do not change Lua game state.

### Development build 0.3.30d

- Expand the allocated HUD host for final results, restore normal or custom width on exit/collapse, and provide wider default layout allocations.
- Add two gameplay screenshots and highlight substantial feature and playability improvements since v0.2.39 in the README.

### Development build 0.3.29d

- Default Usable spawn checkpoint (formerly Traffic ready) accepts verified local terrain and surrounding collision immediately even when no nearby traffic or AI roads exist. Destination and stability safeguards and strict Custom checks remain.
- Clear decoded map tiles and invalidate stale requests at new-round transitions while retaining on-disk cache and prefetching the new viewport. Earth remains responsible for unloading streamed world objects.
- Use a two-column final summary on wider displays, with scoring, round selection and actions on the left and the map on the right. Single-column fallback for narrow displays.
- Expand release documentation, add scoring and geographic coverage charts, and add four gameplay screenshots.

### Development build 0.3.28d

- Automatically mark regions with fewer than 75 catalog spawns experimental; retain existing experimental classifications.
- Allow map pins, guess submission and round skips during Return to start. Score immediately and prevent a new teleport until the outstanding one finishes.
- Limit the Return to start status banner to seven seconds without cancelling the teleport.

### Development build 0.3.27d

- Default Return to start no longer requests physics pause or controller freeze, nor waits for a stationary vehicle. Retain teleport and local readiness checks. Experimental timer pause retains the previous hold behavior. Remove the running-timer label.
- Temporarily mute the runtime master audio mixer during inter-round loading and restore its previous level on release or cleanup when supported.
- Increase first-round post-physics settling from two to four seconds without changing scenery readiness criteria.

### Development build 0.3.26d

- Require vehicle resets for Return to start; disable it in Hard and Expert and prevent contradictory Custom and imported seed settings. Disable the experimental timer pause whenever Return to start is disabled.

### Development build 0.3.25d

- Return to start now consumes round time by default. Custom offers experimental timer pausing, off by default; seeds retain the setting. Timeouts during return are finalized after safe arrival.
- Document the upstream Earth teleport reset limitation; BeamGuessr does not request an extra reset during Return to start.

### Development build 0.3.24d

- Prefetch the selected region’s initial guessing-map view during round loading, retain both raster base layers, and batch tile redraws.
- Keep physics paused during inter-round loading and manual round-start confirmation, releasing it with the vehicle. First-round and Return to start settling behavior remain unchanged.

### Development build 0.3.23d

- Remove the full-screen lobby cover and artificial settling delay. Configure the lobby while Earth initializes; Start Game is gated by actual readiness and catalog availability, including if readiness regresses. Round loading covers are unchanged.

### Development build 0.3.22d

- Return to start uses local terrain readiness instead of waiting for traffic or distant streaming, checks stability every 0.25 seconds, and settles for 0.5 seconds after physics resumes. Pending teleports still block release; ordinary rounds retain their existing gates.
- Restore the Benchmark UI app to the playable mod and add a dedicated Benchmark HUD with Debug. Remove visible layout version suffixes and preserve manually selected diagnostic layouts.

### Development build 0.3.21d

- Reduce the continuous lobby readiness settling interval to two seconds and clear orphaned loading overlays when the HUD mounts.
- Introduce fresh Clean HUD v7 and Debug HUD v3 layouts using layout schema v4, with cockpit-visible native gauges and a non-overlapping compass placement.
- Remove the standalone Benchmark UI app from the installable mod; retain its source as an optional development tool.

### Development build 0.3.20d

- Keep the lobby loading cover visible until the world and catalog are ready and the HUD has had five continuous seconds to settle. Remove early dismissal and block Start during this period. Clean up stale loading covers when a HUD is recreated.


### Development build 0.3.19
- Align Lua and UI fallback defaults for Return to start with the presets, including initial lobby and direct launches. Preserve explicit Custom and imported seed rules.

### Development build 0.3.18
- Add a visible Lobby heading to the configuration screen.
- Clarify Confirm round start and add vehicle choice tips covering lobby vehicle changes, speed, terrain, handling, rally cars and civilian vehicles.

### Development build 0.3.17
- Add a geographic clue about real-world gas station brands revealed when stopping at generic station models.

### Development build 0.3.16
- Apply the reviewed tip compendium, including region-scaled scoring, highway exploration, performance settings and coordinate saving guidance.
- Rename the detailed region selector to Play by specific region and the US country dropdown entry to America (USA), retaining the existing country ID and quick choice.

### Development build 0.3.15
- Enable Return to start by default in Practice, Easy, Normal and Hard; keep it disabled in Expert. Custom inherits the selected preset and can override the rule.
- Hide US states on initial lobby and national quick selection; reveal them after North America > United States. Preserve state/county selections.
- Show Return to start availability on difficulty cards and update the corresponding tip and documentation.

### Development build 0.3.14
- Keep the guessing HUD, collapse state, map viewport and reference pins intact during Return to start; show a compact paused-timer status instead of the loading panel. Disable guess submission and editing until the return finishes.
- Correct outdated HUD version fallback labels.

### Development build 0.3.13
- Make Custom difficulty explicitly inherit the currently selected gameplay rules, with updated button guidance and regression tests for all standard presets.

### Development build 0.3.12
- Scale scoring by geographic scope and boundary extent; full points within 10 km worldwide, 5 km on continents, 1 km for countries and first-level subdivisions, and 100 m for counties.
- Show perfect-score and zero-point distances in the selected region banner.
- Apply current scoring to all games, including imported seeds; retain the existing seed format.

### Development build 0.3.11
- Add Australia, Asia and Africa as quick choices.
- Keep the national quick choice highlighted for state, province and county selection; avoid duplicate continent highlights and close the continent browser when a quick region is selected.
- Keep the existing scoring formula unchanged pending review of region-scaled scoring.

### Development build 0.3.10
- Share round/lobby loading screen layout and use a checkpoint-based lobby progress fill.
- Allow configuring during welcome scenery generation; enable manual Start game as soon as Earth can accept a teleport, without waiting for full welcome scenery.
- Record first lobby-start eligibility separately from full readiness. Keep benchmark readiness unchanged.
- Allow earlier HUD handoff after a confirmed welcome destination when native loading has ended.

### Development build 0.3.9
- Reorganize region selection with national quick choices and continental browsing.
- Add experimental California county pools and approximate Canadian/UK subdivision pools; retain national coverage and existing coordinate ordering.
- Frame results maps to the selected region; add lobby loading cover and reserve space at the bottom of the lobby.
- Refine tips, add searchable compendium, and place Precision Compass at top center in refreshed HUD layouts.
- Bind Home to Custom Return to start; no full-screen cover during the return.

### Development build 0.3.8
- Add experimental Custom player release with individually selectable conjunctive readiness checks.
- Rename Back home to Return to start; disable in all standard presets and make it opt-in in Custom.
- Restore Traffic ready on Reset defaults.

### Development build 0.3.7
- Traffic ready releases with collision beneath the player vehicle rather than waiting for all four surrounding collision probes. Keep destination verification, stability, and the conservative fallback.

### Development build 0.3.6
- Expose country selection for all continental regions and worldwide.
- Canadian and UK subdivisions pending polygon data.
- Traffic ready accepts active parked cars or moving traffic, without separately requiring exact terrain or navigation graph readiness; nearby collision and destination checks remain required. Resume physics for traffic while the player vehicle remains locked.


### Development build 0.3.5
- Rename player-facing release options and add a Player release tooltip.
- Group earlier checkpoints under Experimental early release inside the collapsed Performance options (experimental) panel.
- Keep checkpoint IDs, default traffic readiness, and release logic unchanged.

### Development build 0.3.4
- Default release: Traffic spawned, with full-readiness fallback. Earlier thresholds are labeled experimental.
- Non-full release can precede public Earth readiness after verified internal anchor commitment; retain destination and stability checks.
- Continue observing Earth readiness and drained streaming queues after release.

### Development build 0.3.3
- Add experimental release checkpoints with collision, exact local terrain, AI navigation and nearby traffic evidence; retain the default full scenery gate and existing benchmark behavior.
- Replace segmented loading display with a single readiness bar and status. Add Off, Simple and Complex loading diagnostics in Performance options and Debug HUD.
- Remove lobby tagline and consolidate the game header and loading status above the independent columns; expand performance tooltips.

### Development build 0.3.2
- Restore opt-in loading diagnostics and wall-clock readiness candidate observations.
- Add Debug HUD preset and optional translucent scenery inspection during debug loading.
- Condense lobby loading status under Start Game and remove the adjacent performance help button.
- Center and lower Precision Compass slightly to clear the Earth location banner.
- Add Back home in recovery-enabled presets and an independent Custom toggle; use geographic spawn and preserve round timer and driving distance.
- Simplify loading diagnostics display without removing full profiler records; consolidate lobby summary into one loading-status line without geographic location information.
- Narrow the expanded lobby to 1,000 CSS pixels / 55% of viewport and make Region + Game seeds and Difficulty + Settings independent vertical columns.
- Retain full readiness gate and expanded road catalog.

Development milestones, newest first. Early builds were private prototypes; entries describe implemented changes rather than claiming every build was publicly released or tested in-game.

### Development build 0.3.1
- Keep all Custom difficulty controls and their explanatory notes in the difficulty column. Wrap choices and checkboxes within the column; preserve existing settings and catalog.

### Development build 0.3.0
- Expand the road catalog from 31,016 to 224,659 locations, retaining every original coordinate and tag in order; append 193,643 unique roads and exclude 4,523 redundant incoming records.
- Regenerate regional bounds and classifications. All 50 US states and Washington, DC now have playable locations.
- Add a repeatable append tool and merge provenance; validate all runtime coordinates and individual state tags against the packaged database.
- Preserve explicit older game seeds. Generated benchmark suites sample the expanded pool and can produce different destinations.

## Earlier development and release history

### v0.2.60

- Cap expanded lobby at 1,280 CSS pixels and two-thirds of viewport width. Align region and difficulty summaries, keep seed dialogs within their column, and place Confirm round start with Settings.
- Refine region grid and scrollable subregion list. Replace the bottom compass with the native Precision Compass at top center in Clean HUD v4.

## v0.2.59

- Hierarchical region selection: explicit All states / All countries defaults, searchable compact lists, state abbreviations, and persistent parent highlighting. UK is available under Europe; no region IDs or spawn pools changed.

## v0.2.58

- Group performance options and caching help with Reset defaults in the lobby Settings section. Keep Game seeds separate. No gameplay or caching behavior changes.

## v0.2.57

- Widen the expanded lobby, separate seed controls from difficulty and introduce a new clean HUD layout identity to avoid saved-layout overrides.
- Simplify loading screens: one status, plain tips and a compact compendium button; retain diagnostics in Debug.
- Embed public regional bounds, frame on the active region/attempt and add a Fit region map action.

## v0.2.56

- Wider, two-column lobby with compact collapsed HUD and clearer controls. State and country pickers are contextual to the US and Europe, respectively.
- Restore the generated road catalog in the installable ZIP; validate the runtime catalog against the CSV during packaging.
- Shared categorized tip compendium, randomized loading tips, result access and player-facing collapsed loading details.
- Guard teleport requests against walking-mode proxies; try re-entering the previous car, otherwise prompt for manual entry without advancing.
- Add compass and driving messages to the clean HUD.
- Document version-specific Earth settings and suggested tuning profiles.


## v0.2.55

- Separate whole-region choices from individual state/country pickers; label full-region choices explicitly, show the active scope and location count, and distinguish opening a picker from selecting a region. Clarify benchmark whole-region shortcuts and specific region IDs. No changes to catalog or seed behavior.

## v0.2.54

- Add searchable US state and European country choices, state tagging using offline county polygon containment, and regional guessing-map framing (including wrapped antimeridian views). Preserve all 31,016 original coordinates and existing country tags.
- Default ordinary gameplay pre-caching to Off; retain local cache settings on seed import unless explicitly requested. Benchmark settings remain explicit.
- Remove driving-distance caps from standard presets; retain Custom limits and previously saved seed rules. Clarify Confirm round start and stop treating temporarily empty terrain queues as completed terrain.
- Reorganize the player README, record state coverage and boundary provenance, and move detailed developer diagnostics into a dedicated guide.

## v0.2.53

- Add Open logs folder to BeamGuessr Debug, using the native folder explorer and fixed benchmark report directory. Create the directory if needed and show fallback instructions if opening fails. No benchmark or gameplay behavior changes.

## v0.2.52

- Add named custom comparison cases with inherited shared defaults and per-case overrides for caching, timing, AI activity/speed and guess RNG. Add editable/importable schema-1 JSON and compact BGS1 configuration codes, Smoke and all-case timing presets, and configuration examples.
- Add fixed/embedded game seed, paired generated seeds per repeat, independently generated seeds per game, and ordered explicit seed-list policies. Separate the deterministic location RNG from the guess RNG; validate embedded game seeds against the catalog. Archive each run's exact input locations, settings and seed group, and retain reusable suite settings in the manifest. Existing fixed-seed and single-run behavior remains available. No readiness gate changes.

## v0.2.51

- Add a GE-Lua-owned automated comparison suite with selectable cache modes, up to five repeats, optional rotated order, configurable between-run delay, and shared seed/settings. Archive each run separately before resetting; select archived reports in Debug and optionally save JSON plus a summary manifest in the BeamNG user folder. Stop on failure or cancellation and retain the final summary. All runs share one Earth session.

## v0.2.50

- Add Quick, Standard and Extended benchmark timing presets, configurable AI speed cap, stationary test mode, and an independent deterministic guess RNG seed. Include these settings in diagnostic reports. Add compact collapse/expand controls to Benchmark and Debug; recording and automation continue while collapsed.

## v0.2.49

- Move automated benchmark controls into an independently movable and resizable BeamGuessr Benchmark UI app. Keep the loading profiler and debug log in BeamGuessr Debug. Show run status, countdown, completed rounds and stop controls in the standalone app. Both apps observe the same runner; closing a panel does not cancel a run. No changes to caching, AI, seeds or loading behavior.

## v0.2.48

- Add an opt-in automated benchmark runner to BeamGuessr Debug. Reuse imported seeds, override cache settings explicitly, wait for lobby readiness and configurable warmup, drive with vehicle AI, submit deterministic pseudo-random guesses, wait at round results, and stop on the final summary. Record settings, AI command/acknowledgement, actual driving distance, timing and completion in the loading report. A configurable load timeout stops failed runs without bypassing readiness. Existing manual gameplay is unchanged.

## v0.2.47

- Move the Ground milestone between World and Arrival in the loading screen. Preserve independent readiness signals, fallback logic and all loading requirements. Add a UI regression assertion for the display order.

## v0.2.46

- Condense the loading interface into independently expandable player-facing terrain, vehicle and cache sections. Preserve detailed profiling in BeamGuessr Debug, including the last observed readiness fields. Reserve a hidden-until-populated loading tip area. Add an opt-in Debug loading screen toggle in BeamGuessr Debug; technical details are hidden by default and profiling continues regardless. No changes to loading or cache scheduling.

## v0.2.45

- Replace the coarse readiness percentage with seven live milestones and an explicit current operation. Group expanded details by terrain, spawn, pre-cache, resources and gate durations; show saved-area counters separately from foreground readiness. No loading logic changes.

## v0.2.44

- Collapse loading details by default for each round attempt; expand to see terrain LOD, queue peaks, cache status, Lua heap and observed gate durations.
- Add sampled GE Lua heap, update delta, independent readiness observations and UTC timing to the profiler. Include an optional Windows process resource sampler in the source tools. No changes to cache scheduling or readiness gates.

## v0.2.43

- Split round initialization and cache polling into smaller Lua closures to stay within the legacy LuaJIT upvalue limit. Guard failed extension loads and lobby handoff; preserve the existing lobby coordinate and redirect fallback.
- Preserve v0.2.42 pre-cache behavior and add regression checks for the runtime closure limit and missing gameplay extension.

## v0.2.42

- Default to 1 km pre-cache radius and zero delay. Retain matching saved-area jobs through results and destination loading; clean up on round start, failure, cancellation or reconfiguration.
- Report cache progress at teleport and readiness, shadow local terrain/collision observations, and completed-game benchmark seeds. Keep normal priority and strict gameplay readiness gates unchanged.

## v0.2.41

- Extend the loading profiler with cache scheduling gates, request acknowledgements, sampled area states and numeric progress counters, job-to-round matching, stop reasons and cleanup observations.
- Retain the existing cache priority, scheduling and cancellation behavior for comparison.

## v0.2.40

- Add a loading profiler to the optional BeamGuessr Debug app with live readiness-gate timing, native lobby launch timing, recent load attempts and pre-cache observations.
- Add copyable timing reports; preserve existing readiness and pre-cache scheduling.

## v0.2.39

- Keep Quick tips and GitHub information at the top of the lobby, collapsed by default.

## v0.2.38

- Widen default HUD app and clean layout to 640 px; retain narrower gameplay panel.
- Request a vehicle reset before each round teleport, including restricted difficulties.
- Retain active-round recovery restrictions and stabilization checks.

## v0.2.37

- Replace native Custom configuration dropdowns with clickable option buttons.

## v0.2.36

- Restore expanded Quick tips and GitHub information above the pinned Start game control.

## v0.2.35

- Pin a prominent Start game control with live readiness status above scrollable configuration.
- Widen the lobby, collapse Quick tips and compact GitHub controls.
- Default to Easy difficulty.

## v0.2.34

- Replace blocked external-browser links with a selectable repository URL and clipboard action in the lobby and final results.

## v0.2.33

- End game from round results preserves completed rounds in the final summary.
- Try the UI host external-browser bridge before the existing native fallback.

## v0.2.32

- Temporarily disable the lobby cover; allow configuration during scenery streaming.
- Show live lobby readiness details and gate only game start.

## v0.2.31

- Prefer platform URL opening when available, with native browser fallback and diagnostic logging.
- Verify packaged road catalog against the original v0.2.26 distribution.

## v0.2.30

- Restore embedded road catalog in the installable package.
- Cover the full viewport during lobby terrain initialization.
- Report missing catalog explicitly.

## v0.2.29

- Compact side-by-side project buttons; native browser requests without clipboard fallback.
- Add media gallery, reference test hardware and vehicle stabilization known issue.

## v0.2.28

- Simplify HUD tooltips.
- Add gameplay screenshots and prominent loading-time guidance.
- Move standalone collection utilities to BeamGuessr-Tools; retain mod build scripts.

## v0.2.27

- Gate configuration on Earth and vehicle readiness; show a lobby loading panel.
- Add GitHub issue and report links with selectable URL and clipboard fallback.
- Centralize current known issues in GitHub Issues.

## v0.2.26

- Prioritize geographic and road clues over procedurally generated architecture in Quick tips.
- Streamline player documentation, add Quick start tips, and refresh the known loading-time issue.
- Consolidate developer instructions in CONTRIBUTING.md; retain data and licensing notices.

## v0.2.25

- Consolidate vehicle selection advice into Quick tips and explicitly include icy roads.

## v0.2.24

- Copy game seed from final results: exports the actual completed game configuration and ordered requested spawn coordinates, including successful replacement destinations. Saves the code locally for easy replay; no coordinates exposed before completion.
- Configuration lobby includes quick gameplay tips and an external GitHub README link.

## v0.2.23

- Separate base-map controls from two visually distinct overlay switches, both enabled by default for new games.
- Reuse Earth’s transparent roads-and-labels tiles over Satellite, Roads and Borders; keep borders above imagery and pins above all layers. Borders remains fully offline with Roads & labels disabled.

## v0.2.22

- Introduce short BG3 bit-packed, URL-safe seed codes with checksum and catalog-order-independent coordinates; retain BG1/BG2 import.
- Show per-round gameplay duration in round results, final history and selected map-point details, plus total gameplay duration excluding loading and result screens.
- Clarify per-round difficulty limits, configuration lobby status, road/surface/weather vehicle guidance and End game action; refine spacing and wrapping.

## v0.2.21

- Combine distance driven and driving allowance into one compact, unit-aware HUD row; show Unlimited for uncapped games.

## v0.2.20

- Set timed preset driving allowances to an 85 mph equivalent, rounded to 0.1 km (57 / 34.2 / 22.8 / 11.4 km); Easy is 25 minutes.
- Follow BeamNG’s global length-unit preference in gameplay HUD, configuration, cache radius and result distances. Round gameplay distance displays to whole units and show the driving allowance in preset cards, loading and active round info. Preserve older seed limits and internal kilometer scoring.

## v0.2.19

- Render custom hover and keyboard-focus tooltips outside the scrolling HUD to avoid native tooltip suppression and clipping.
- Simplify final actions: remove complete minimize, retain the collapse arrow, and rename Game settings to Configure new game.

## v0.2.18

- Add offline Borders layer and independent country/subdivision overlay for Satellite and Roads; use Natural Earth and bundled GMT/Basemap subdivision lines (limited coverage).
- Export compact BG2 seeds using positional fields and boolean flags; continue importing BG1 with exact coordinates and unchanged settings.
- Set Easy/Normal to 15 minutes and 25 km, Hard to 10 minutes and 17 km, Expert to 5 minutes and 8 km. Keep Practice and camera/reset restrictions unchanged.
- Explicitly show that loading consumes zero round time; use orange dashed guess-to-actual connections.

## v0.2.17

- Final results: prominent total score, round history and all actual/guess map markers; select and visit scored points, copy current vehicle coordinates, replay with the same settings and fresh locations, or fully minimize to a restore button.
- Size the HUD background to its contents while retaining the full available layout height and 520 px width. Keep maps at a responsive bounded height.
- Resolve the paused-velocity readiness deadlock by resuming physics when local terrain is ready, then verify collision and stability with physics running. Restart the settling window without re-pausing on readiness regressions.
- Expert uses the vehicle driver-seat camera only; block stock camera-switch actions and enforce the native camera name. Custom has an optional first-person setting; older seed configurations remain importable.

## v0.2.16

- Route the native map action (M) to the guessing panel during scored rounds, including reopening a collapsed HUD. Block stock Home/save Home actions during the welcome lobby and scored game; restore on cancellation or mission exit.
- Add a bottom-edge collapse/expand arrow while retaining the compact driving HUD and full-height settings/map panel.
- Fix road, satellite, provisional satellite and label image paths: use Earth's mapTilePath result instead of assuming its old maptiles cache directory. Retain legacy fallback and retries.
- Own a native physics pause request during round loading; release it once ready (or after manual confirmation), then hold the screen and vehicle lock for two seconds of unpaused settling before starting the timer. Recheck readiness; release our pause on cancel/error/unload. Native welcome launch is unchanged.

## v0.2.15

- Extend the BeamGuessr settings and map app to the available HUD height, retaining the 520 px width and compact driving view. Migrate saved placement through the native app version.
- Slightly increase panel transparency (92% background opacity). Keep controls and text opaque.
- Default to High background caching (data + supported world prebuild), 2 km radius and five-second delay. Reset defaults restores these settings.
- Preserve the v0.2.14 native launch path, reported working on BeamNG 0.40.6.

## v0.2.14

- Initialize the installed Freeroam configurator with getConfiguration and setSpawnPoint, then open its verified menu.freeroamLevels.vehicles wizard route directly.
- Intercept the native startFreeroamByName entry point as well as startFreeroam, preserving the stock vehicle/configuration and enabling the Yosemite startup override before level loading.
- Keep a stock-main-menu fallback for incompatible versions. No stock game files are bundled or changed.

## v0.2.13

- Disable guessed native Freeroam child routes after a live missing-setLevel error. Arm the Yosemite lobby and return to the stock main menu instead; the stock Freeroam button initializes its own wizard. Direct vehicle-step entry remains pending verification against installed game files.

## v0.2.12

- Restore unthrottled v0.1.x tile polling; retry stalled or failed image decoding with cache-busting URLs. Track provisional satellite tiles and report pending tile diagnostics. Live imagery verification pending.

## v0.2.11

- Simplify seed controls to Save seed and Load seed dialogs; saving does not activate a seed and random games remain the default.

## v0.2.10

- Add lobby seed export/import: save the full game configuration and ordered exact round coordinates as a shareable BG1 code, with a local last-saved slot.
- Preserve the prepared first location when possible and pre-cache the next seeded coordinate; seeded load failures retry the same location.
- Validate seed schema, configuration and road coordinates against the installed catalog.

## v0.2.9

- Replace exponential scoring with smooth power decay to zero at 4,000 km; retain 5,000 points within 1 km and exactly 1,000 at 1,600 km.

## v0.2.8

- Recalibrate exponential scoring to 1,000 points at 1,600 km, retaining full credit within 1 km and zero beyond 4,000 km.
- Driving caps now lock the vehicle rather than ending the round. The timer and guess controls remain active; normal resets/recovery are blocked until the round ends.
- Show a driving-limit notification; freecam movement is not counted as vehicle travel.

## v0.2.7

- Award zero points for guesses more than 4,000 km away. Retain the 1 km perfect-score radius and existing 500 km decay scale.

## v0.2.6

- Rename Beginner to Practice; add Expert (2 minutes, 3 km).
- Easy: 20 minutes, 33 km, freecam and resets. Normal: 10 minutes, 17 km, vehicle cameras and resets. Hard: 5 minutes, 8 km, vehicle cameras, no resets. Expert also disables resets.
- Custom supports 20 minutes and 33 km; default region and performance settings unchanged.
- Increase active-round HUD padding, spacing and timer bar thickness. Display reset restrictions on preset cards.
- Award 5,000 points within 1 km; outside that radius use a steeper 500 km exponential decay, capped at 4,999. Scoring remains distance-only.

## v0.2.5

- Return to native Freeroam vehicle/configuration selection; discover stock routes at runtime and fall back to the normal Freeroam menu when needed.
- Fixed unscored Yosemite Valley welcome area, with native vehicle retained and clean BeamGuessr HUD applied automatically.
- Move region, difficulty, Custom and Performance setup to the in-world HUD.
- Reserve and optionally pre-cache round one while the welcome area is playable; changing region or road/random mode replaces the reservation. Reuse the reserved coordinate when starting.
- Keep subsequent round caching, full timer, readiness checks, manual confirmation and detailed scored-round loading screens.
- Native route discovery, startup-place override and live Earth caching remain experimental.

## v0.2.4

- Attempt direct native vehicle selection using the installed stock selector action; no Freeroam map wizard. Include a searchable installed-vehicle fallback.
- Compact performance help icon, hover descriptions, and more spacing in setup controls.
- Detailed initial loading screen with elapsed time, live readiness metrics, and cancellation.
- Native selector invocation and live UI transitions remain experimental.

## v0.2.3

- Native Freeroam vehicle selection before game configuration (experimental handoff).
- Button-based performance settings; Medium data-only cache defaults to 2 km and 5 seconds.
- Explicit Play navigation and HUD acknowledgement before first-round countdown; HUD rebuilds no longer cancel rounds.
- New clean layout with empty bottom-left corner.
- Optional manual confirmation after each round is fully ready; timer and vehicle remain held until Begin round.

## v0.2.2

- Optional next-round background data caching / world prebuilding with configurable radius and start delay; current scenery takes priority.
- Separate Performance options and help in both launchers; optional reduced map request rate.
- Hard disables vehicle reset/recovery inputs; Custom can toggle resets.
- Temporary cache jobs cleaned up without clearing downloaded data. Live integration pending.

## v0.2.1

- Centered opaque pre-launch configuration, installed vehicle/config selection, default United States region, and experimental direct startup coordinate via Earth’s virtual saved-place lookup. Falls back to a single redirect only if Earth loads a different location.

## Unreleased

- Added repository documentation, contributor guidance, proposed software license and data/third-party notices.
- Included the separate Road Collector source and documentation.

## v0.1.22

- 31,016 fixed coordinates from the expanded Overture export; duplicate feature IDs removed, country tags assigned, regional counts cached, and Lua coordinate tables emitted in batches of 1,000.

## v0.1.21

- Automatic recovery from terminal location-loading failures and rejected teleports; up to three replacement attempts in the same region without consuming a round.

## v0.1.20

- Voluntary skips now consume a round, discard the selected guess and award zero points; final-round skips finish the game.

## v0.1.19

- Removed the per-round loading deadline, added a slow-load notice after three minutes and extended initial Earth launch timeout to 15 minutes.

## v0.1.18

- Clean five-app HUD: BeamGuessr, damage, tachometer, engine start/stop and turbo gauge. Removed location-revealing apps and obsolete HUD guidance.

## v0.1.17

- Expanded round loading splash with five readiness checks, elapsed time and available terrain-streaming metrics.

## v0.1.16

- Event-based Lua launch bridge, full-screen launch overlay, staged progress bars and retry/acknowledgement handling.

## v0.1.15

- Removed World and Offline map buttons; retained automatic offline fallback and Satellite/Roads controls.

## v0.1.14

- Switchable satellite and road layers, ocean-blue satellite background and cached imagery while zooming; pins and zoom retained on switching.

## v0.1.13

- Simplified region selection; removed country dropdown and visible location counts; moved More/Less below region buttons.

## v0.1.12

- Added native menu initialization diagnostics and simplified route registration to address startup failures.

## v0.1.11

- Replaced menu DOM injection with native route and MainMenuButtons registration for the More menu.

## v0.1.10

- Blocked Earth and stock map access during rounds; introduced satellite tiles, white loading background and direct click-to-place guess/temporary pins.

## v0.1.9

- Added region selector independent of difficulty, approximate country tags, initial dedicated launcher and HUD layout.

## v0.1.8

- First full static-road build with 1,500 road-geometry-backed coordinates; one teleport per ordinary round, no runtime road search.

## v0.1.7

- Static-road catalog pipeline and optional loading splash. Preview initially lacked a verified global catalog; later test sample contained 18 road-data-derived points.

## v0.1.6

- Restored preset driving limits based on approximately 100 km/h: Easy 17 km, Normal 8 km, Hard 3 km; Beginner unlimited.

## v0.1.5

- Expanded candidate anchors to 760; added current-location scoring, experimental uniform globe spawning and native raster map tiles. Removed preset driving caps at this stage.

## v0.1.4

- Added separate Custom mode, read-only preset summaries, asset-based readiness and vehicle locking; removed Use current spawn and introduced road proximity checks/retries.

## v0.1.3

- Added Beginner/Easy/Normal/Hard presets, 2/5/10 minute and unlimited timers, freecam control, cumulative driving limits and temporary reference pins. Introduced an experimental detailed online map.

## v0.1.2

- Added timed rounds, configurable round counts, region and movement options, labels, skips and automatic guess submission at timeout.

## v0.1.1

- Added BeamGuessr Debug UI app, teleport-event diagnostics and a stabilization fix for late completion events.

## v0.1.0

- Initial single-player prototype: five rounds, 88 approximate anchors, offline guess map, geographic distance-based scoring and an optional current-spawn mode.

## Road Collector (separate utility)

### v1.2

- Expanded to 10,000 anchors, up to 100 km sampled search radius, and up to 20 points per anchor.
- Added dispersed search windows, spatial deduplication, checkpoint migration and crash recovery.

### v1.1

- Added automatic Overture release detection, improved failure handling and resumable collection.

### v1.0

- Initial Windows-friendly collector with Overture and OSM modes, source geometry capture and incremental exports.
