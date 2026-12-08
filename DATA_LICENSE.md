# Geographic data license and attribution

## Road catalog — ODbL 1.0

**© OpenStreetMap contributors, Overture Maps Foundation. Data from TomTom.**

The road database distributed with BeamGuessr is derived from the Overture Maps Foundation Transportation theme (`segment` features), which is licensed under the [Open Data Commons Open Database License, version 1.0 (ODbL)](https://opendatacommons.org/licenses/odbl/1-0/). This notice applies to the extracted road database and its generated coordinate representation, not to BeamGuessr's software as a whole.

- Upstream attribution: https://docs.overturemaps.org/attribution/#transportation
- Dataset documentation: https://docs.overturemaps.org/guides/transportation/
- OpenStreetMap attribution and licensing: https://www.openstreetmap.org/copyright
- TomTom: https://www.tomtom.com/
- Full ODbL legal text: https://opendatacommons.org/licenses/odbl/1-0/

## Distributed data and provenance

| Item | Description |
| --- | --- |
| `data/roads.csv` | Extracted road database, including coordinates, feature IDs, source release, segment endpoints and retrieval timestamps. |
| `beamguessr/road-catalog.csv` in a built mod ZIP | Machine-readable copy of the road database used for the build. |
| `beamguessr/catalog-provenance.json` in a built mod ZIP | Build metadata, source releases, region counts and validation information. |
| Generated `lua/ge/extensions/beamGuessr.lua` road table | Compiled representation of the database; the database portion remains subject to ODbL. |

The v0.3.0 catalog contains 224,659 points from Overture release `2026-11-18.0`. The collector samples road centerlines and retains source geometry and IDs. The v0.3.0 expansion preserves all 31,016 previous entries and adds 193,643 unique points from a 198,166-row collector export; 4,523 redundant incoming rows were excluded. Approximate country tags are assigned from Natural Earth boundaries. The database has been checked against the recorded geometry, not independently re-fetched or checked for drivability in the game.

## Redistribution

When distributing the database or a derivative database, preserve attribution and notices, comply with ODbL's applicable share-alike provisions, and provide the machine-readable database or an appropriate means of obtaining it as required by the license. Do not apply the software license to the ODbL database. Retain source fields and disclose material changes; include any additional attribution required by the specific data sources you add. This summary is not a substitute for the full license.

Future catalogs collected directly from OpenStreetMap are likewise subject to ODbL and must credit OpenStreetMap contributors. If different source releases or providers are combined, preserve per-row provenance and update these notices and the release metadata.

## Other geographic data

- `mod/ui/modules/apps/BeamGuessr/map.json`: offline boundaries derived from [Natural Earth](https://www.naturalearthdata.com/about/terms-of-use/), whose geographic data is public domain. Made with Natural Earth.
- Satellite and road tiles are provided by BeamNG.Earth at runtime; BeamGuessr does not distribute the tile cache or confer rights to redistribute it. See [Earth's data-source notices](https://github.com/TecnaGamer/BeamNG.Earth#data-sources-and-attribution), including provider-specific terms for EOX, Copernicus Sentinel data, USGS and other imagery. Some imagery has noncommercial restrictions.

For software and integration notices, see [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

- `mod/ui/modules/apps/BeamGuessr/borders.json`: modified subdivision linework derived from basemap-data 2.0.0 (Jeff Whitaker and Matplotlib developers), GSHHG 2.3.6 / GMT 5.x, LGPL-3.0-or-later. Upstream source: https://github.com/matplotlib/basemap and https://pypi.org/project/basemap-data/2.0.0/. The JSON is rounded to five decimal places and includes bounding boxes; the preferred editable form is JSON, reproducible with `tools/build_borders.py`. Full GPL and LGPL license texts are bundled under `beamguessr/licenses/`. The lines are incomplete and not an authoritative boundary representation.

- `data/state-tags.json` and `mod/ui/modules/apps/BeamGuessr/regionBounds.json`: derived state tags and bounding extents from Basemap-data 2.0.0 `UScounties.shp`, originating with the NOAA Coastal Geospatial Data Project according to the [Basemap API documentation](https://matplotlib.org/basemap/stable/api/basemap_api.html#mpl_toolkits.basemap.Basemap.drawcounties). Exact source vintage is not recorded in the installed data. The build does not redistribute the original county geometry; it retains state tags, counts, extents and a source SHA-256. Reproduce using `tools/build_regions.py` and the upstream package; existing GSHHG notices and license texts are retained. Country extents use the bundled Natural Earth data. Boundary-derived classifications are approximate; this is not an authoritative administrative boundary dataset.

## Additional subdivisions (v0.3.9)

California county tags use the Basemap-data UScounties.shp polygon dataset (NOAA, vintage unspecified). Canadian/UK fallback tags use hand-defined interior rectangles intersected with the existing country classifications; these are not official boundaries and are experimental. The generated subdivision-tags.json records method, counts, and catalog digest.
