# BeamGuessr Road Collector v1.2

A standalone Python desktop utility for collecting geographically diverse, fixed road coordinates for BeamGuessr. It runs independently of BeamNG.drive and BeamNG.Earth.

## Installation and first run (Windows)

1. Install [Python 3.11 or newer](https://www.python.org/downloads/windows/) with the Python launcher and Tcl/Tk support.
2. Open this folder in a writable location. Double-click `Start_Collector.bat`. The launcher creates a local virtual environment and installs `overturemaps==2.1.1` and `shapely>=2,<3` if needed.
3. Choose Overture, Auto release, all regions, 100,000 m search radius, five points per anchor, and 12 anchors per run.
4. Select a writable output folder and click Start / resume. Check the log for successful downloads before starting a large collection.
5. Set Anchors / run to `0` to process all pending anchors, or enter a batch size such as `100` or `1000`.

For OpenStreetMap without Overture dependencies, use `Start_OSM_Only.bat`. On other platforms with tkinter and the dependencies installed, run `python3 collector.py` directly. No separate Earth checkout is required.

## Configuration

| Setting | Explanation |
| --- | --- |
| Source | Overture (recommended for bulk work) or OpenStreetMap via public Overpass. |
| Release | Auto resolves the current available Overture release and pins it for a nonempty run. |
| Region | All regions or a selected continent. |
| Search radius | Maximum distance from the anchor, up to 100 km. |
| Points per anchor | Target number of distinct eligible points, up to 20. |
| Anchors / run | Number of pending anchors to attempt; zero means all remaining. |
| Output folder | Holds the cumulative catalog and progress files. |

## The 10,000 anchors

Anchors are geographic search centers, not spawn coordinates. The file `anchors.csv` retains 760 original named anchors and 9,240 generated land samples from Natural Earth country polygons. The weighting favors Europe and North America.

| Region code | Region | Anchors |
| --- | --- | ---: |
| `na` | North America | 2,200 |
| `eu` | Europe | 2,200 |
| `sa` | South America | 1,400 |
| `af` | Africa | 1,400 |
| `as` | Asia | 1,400 |
| `oc` | Oceania | 1,400 |

Append custom anchors to the CSV without altering its header or existing rows:

```csv
region,name,lat,lon,source
na,Chico California,39.7285,-121.8375,custom
eu,Innsbruck Austria,47.2692,11.4041,custom
```

Generated survey names identify search centers rather than named towns. Some anchors are remote or roadless. Region labels follow the anchor; a road close to a geographic boundary may actually fall in another country or region.

## How road sampling works

At radii of 5 km or less, the collector queries nearby road geometry and chooses eligible points close to the anchor. At larger radii, it queries several deterministic dispersed windows of at most 5 km radius inside the requested search circle. It samples, rather than exhaustively downloading the entire 100 km circle. Each window yields at most one point; additional windows and the anchor itself can be attempted, up to `max(4, 2 * points) + 1` windows per anchor.

Eligible road classes are trunk, primary, secondary, tertiary, unclassified and residential. Known bridges, tunnels, construction, nonzero levels and certain access restrictions are excluded. Coordinates are sampled directly along eligible segment geometry. Points are separated by at least 250 m globally and use distinct feature IDs within each anchor. These checks do not guarantee an in-game road surface or drivability.

Five points per anchor across 10,000 anchors gives a theoretical maximum of 50,000 coordinates. A full run can require tens of thousands of requests. Use small batches initially; respect provider limits and avoid parallel runs sharing one output folder.

## Resume and expand a catalog

Stop the previous collector and back up its entire output folder. Choose that folder in the new collector. Keep the same source and release. Radius, points per anchor and appended anchors can change without discarding existing completed anchors; changes apply only to pending anchors. Auto retains a pinned release for a nonempty run. If the old Overture release is no longer hosted, start in a fresh folder with Auto and retain the previous CSV for later merging and validation.

The collector journals completed anchors, refreshes the full CSV and `progress.json` after every 25 successful anchors and on stop/finish, and replays the journal after interruption. Failed requests remain pending; anchors with no eligible roads are marked complete. Stop waits for the active request and discards any incomplete anchor. Do not delete checkpoint files while collecting.

## Import into BeamGuessr

The cumulative output is `beamguessr_roads.csv`. It includes source, release, feature ID, road class, heading, source segment endpoints and retrieval timestamps. From the **repository root**, run:

```powershell
py tools/import_roads.py --csv "C:/path/to/beamguessr_roads.csv" --deduplicate --output beamguessr-custom.zip
```

This replaces the bundled catalog with the validated input. Use the full cumulative export, not only the latest batch. Duplicate coordinates and source IDs are removed with `--deduplicate`. The importer requires at least 500 points across all six regions. Install the generated ZIP in the BeamNG user folder's `mods` directory after removing older BeamGuessr versions.

## Troubleshooting

- Release or index unavailable: use Auto in a new output folder if the prior pinned release has expired. Preserve the old data.
- Failed requests: try a small batch, check connectivity and provider availability; retry pending anchors later.
- Dependency installation fails: verify Python 3.11+, the Python launcher and tkinter, or use the OSM-only launcher.
- Low yield: increase the search radius or expand the anchor catalog. No road guarantee exists for remote search centers.

## Tests and data attribution

```sh
python3 -m unittest -v test_collector.py
```

The v1.2 utility has offline coverage for filtering, sampled searches, migration and checkpoint recovery. The collector's geographic data is subject to its upstream licenses. See [DATA_LICENSE.md](../../DATA_LICENSE.md) and [THIRD_PARTY_NOTICES.md](../../THIRD_PARTY_NOTICES.md).
