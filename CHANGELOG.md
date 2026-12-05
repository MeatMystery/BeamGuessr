# Changelog

Development milestones, newest first. Early builds were private prototypes; entries describe implemented changes rather than claiming every build was publicly released or tested in-game.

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
