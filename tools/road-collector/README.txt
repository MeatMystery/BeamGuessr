BEAMGUESSR ROAD COLLECTOR 1.2
============================
One-time Windows-friendly utility for building a fixed road-coordinate catalog.
No running BeamNG or Earth installation is needed.

QUICK START
1. Extract the entire ZIP to a writable folder. Install Python 3.11+ with the
   Python launcher and Tcl/Tk if needed.
2. Double-click Start_Collector.bat (first launch installs dependencies).
3. Default: Overture, Auto release, all regions, 100,000 m radius,
   5 points/anchor, 12 anchors/run. Test this small batch first.
4. Set Anchors/run to 0 to process all pending anchors, or choose a batch size.
5. Stop after request when you have enough points; upload beamguessr_roads.csv.

UPGRADE FROM 1.1 / KEEP YOUR EXISTING POINTS
Stop and close the old collector. Back up its entire output folder.
Extract 1.2 separately, then use Browse to select your old output folder
(containing progress.json and beamguessr_roads.csv). Keep the same source and
release (Auto pins the previous release). Radius and point count may change;
completed anchors stay complete and existing points remain. New settings apply
only to pending anchors. The 760 original anchors are retained with identical
keys. New anchors can be appended to anchors.csv without resetting progress.
If your pinned release is no longer hosted, select a fresh folder and Auto.
Do not delete the previous catalog; separate CSVs can be merged later.
Do not run two collectors against the same folder at once.

ANCHOR CATALOG
Exactly 10,000 search centers: NA 2,200, EU 2,200; SA, AF, AS and OC 1,400 each.
760 original named anchors + 9,240 deterministic land samples, generated from
Natural Earth's low-resolution country polygons (population/area weighting,
with spacing checks). Synthetic samples are labelled Country survey NNN, not
invented town names. Some may fall in remote, roadless or coastal areas.
The polygon source is coarse and not a road dataset. Region labels describe
the anchor; selected road points near a boundary may cross a country/region.
Natural Earth data is public domain: https://www.naturalearthdata.com/about/terms-of-use/
Regional selection is interleaved proportionally for balanced partial runs.
You can edit anchors.csv in a text editor; preserve its header and original
rows to retain completion keys. Codes: na, sa, eu, af, as, oc.

BROAD SEARCH
Up to 5 km: the previous single local bounding-box search (split at dateline
if necessary) finds nearest eligible road points in the radius.
Above 5 km: several deterministic, dispersed windows, each at most 5 km radius,
are placed inside the requested search circle. The first set of windows is
stratified across radial distances and bearings. Each window yields at most
one eligible point; if needed, additional windows and finally the anchor
itself are attempted, up to max(4, 2 * points) + 1 windows per anchor.
This is a sampled search, NOT an exhaustive scan of the 100 km circle.
Each result is checked against the original radius, uses actual geometry,
and retains its original segment endpoints, feature ID and heading.
Min separation is 250 m globally; unique road IDs within each anchor.
Eligible road classes: trunk, primary, secondary, tertiary, unclassified and
residential. Known bridges, tunnels, construction, nonzero levels and certain
access restrictions are excluded. This does not guarantee in-game collision.
At 5 points/anchor, 50,000 points is a theoretical maximum, not a promise.
A complete run can require tens of thousands of requests; use smaller batches.

OUTPUT / RESUME
Completed anchors are journaled to disk after each success; full CSV and
progress.json snapshots are refreshed every 25 successful anchors and when
stopping/finishing. A partial crash journal is replayed at next launch.
Failed requests remain pending; anchors with no suitable roads are marked
complete. Stop waits for the active request; an incomplete anchor is discarded.
Auto resolves the current Overture release, then pins it for a nonempty run.
Full global scans are disabled. OSM mode uses public Overpass with serialized
requests and delays; Overture is recommended for bulk runs.

DATA / ATTRIBUTION
Overture Maps Foundation transportation data (including OpenStreetMap
contributors); OSM data copyright OpenStreetMap contributors, ODbL 1.0.
https://docs.overturemaps.org/guides/transportation/
https://www.openstreetmap.org/copyright
https://docs.overturemaps.org/getting-data/overturemaps-py/
Preserve source fields and applicable attribution when redistributing data.

VALIDATION
13 offline tests pass with simulated road data, including migration, broad
search, journal replay, filtering and geometric checks. Live downloads and
Windows execution of 1.2 are not tested in this environment.
