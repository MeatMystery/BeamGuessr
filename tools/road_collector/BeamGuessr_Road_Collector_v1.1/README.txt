BEAMGUESSR ROAD COLLECTOR 1.1
============================
A one-time utility for preparing a fixed road-coordinate catalog for BeamGuessr.
It does not need BeamNG, BeamNG.Earth, or an Earth source checkout.

WINDOWS QUICK START
1. Extract the entire ZIP to a writable folder.
2. Install Python 3.11 or newer (64-bit recommended) from python.org if needed.
   Keep the Python launcher and Tcl/Tk enabled in the installer.
3. Double-click Start_Collector.bat. On first launch it creates a local .venv
   and installs the official Overture client and Shapely. Internet required.
4. Leave the default source as Overture, all regions, 2,500 m, 3 points/anchor.
   Set Anchors / run to 12 and click Start / resume to test your connection.
5. If the log shows successful requests, set Anchors / run to 0 and resume.
6. Upload output/beamguessr_roads.csv to ChatGPT to integrate into the mod.
   You can stop early as soon as you have enough points. The default maximum
   is 2,280 points, not a guaranteed yield.

The default release is Auto, which resolves the current Overture release from
its official STAC catalog. As of December 4, 2026, this is 2026-11-18.0.
Overture only hosts the two latest monthly releases; older releases may return
404. Auto pins the resolved release when resuming a nonempty catalog. Use a
fresh output folder if changing source, release, radius or point count. An
empty failed checkpoint can be reused automatically. Full global scans are
intentionally blocked; if the index fails, check the release or try OSM.
Region and anchors/run can be changed while resuming the same catalog.

OSM ALTERNATIVE
Start_OSM_Only.bat launches the app without third-party packages. Choose OSM.
OSM mode uses the public Overpass API serially with delays; use small batches
and respect server availability. If requests fail repeatedly, it stops rather
than continually hitting the API. Overture is recommended for a large catalog.

HOW IT WORKS
760 worldwide search anchors are bundled. They are NOT treated as road points.
Only downloaded road geometry is used to select actual output coordinates.
The app accepts selected public motor-road classes; it rejects known bridges,
tunnels, nonzero levels, construction, and restricted roads conservatively.
It samples interior points on centerline segments within the search radius,
keeps points at least 250 m apart, and chooses distinct road IDs per anchor.
The six regions are interleaved so a partial run has wide geographic coverage.
Each output row records coordinates, source feature ID, dataset release,
road class, segment endpoints, heading, retrieval time and OSM ID if available.
No runtime snapping, random offset or search is required in BeamGuessr.
Road data is not a guarantee of generated terrain or collision in the game.

RESUME / OUTPUT
progress.json and beamguessr_roads.csv are saved after every successful anchor.
Stop after request waits for any active network operation to finish.
Errors are left pending for another run. Anchors with no eligible roads are
marked complete; to try them with a larger radius, use a new output folder.
Do not run two collectors against the same output folder simultaneously.
The app does not modify any game files. It only exports a catalog.

DATA / ATTRIBUTION
Overture Maps Foundation transportation data (including OpenStreetMap
contributors); OSM data copyright OpenStreetMap contributors, ODbL 1.0.
https://docs.overturemaps.org/guides/transportation/
https://www.openstreetmap.org/copyright
https://docs.overturemaps.org/getting-data/overturemaps-py/
Preserve the source fields and applicable attribution when redistributing data.

VALIDATION
Local unit tests exercise geometry, filtering, resume, geographic distribution,
and handling of failed requests. The Tk interface was launched under Linux.
Windows execution and live Overture/OSM requests have not been tested here.
