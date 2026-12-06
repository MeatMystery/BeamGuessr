# Third-party notices

BeamGuessr is an independent community add-on. It requires BeamNG.drive and BeamNG.Earth, but does not require BeamMP to play. Names and trademarks remain the property of their respective owners. No affiliation or endorsement is implied.

## BeamNG.Earth

- Project: https://github.com/TecnaGamer/BeamNG.Earth
- License: [MIT](https://github.com/TecnaGamer/BeamNG.Earth/blob/main/LICENSE)
- Copyright (c) 2026 TecnaGamer
- Role: streamed world, coordinate and teleport APIs, map tiles, readiness signals and HUD integration. The historical catalog builder also calls Earth road-selection code from a separate Earth checkout.

Preserve the upstream MIT notice for any copied or adapted portions. The upstream license text is included below for reference.

> MIT License
>
> Copyright (c) 2026 TecnaGamer
>
> Permission is hereby granted, free of charge, to any person obtaining a copy
> of this software and associated documentation files (the "Software"), to deal
> in the Software without restriction, including without limitation the rights
> to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
> copies of the Software, and to permit persons to whom the Software is
> furnished to do so, subject to the following conditions:
>
> The above copyright notice and this permission notice shall be included in all
> copies or substantial portions of the Software.
>
> THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
> IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
> FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
> AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
> LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
> OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
> SOFTWARE.

## BeamMP

- Project: https://github.com/BeamMP/BeamMP
- License: [GNU AGPL version 3](https://github.com/BeamMP/BeamMP/blob/development/LICENSE)
- Reference: [Vue main-menu registration](https://github.com/BeamMP/BeamMP/blob/development/ui/ui-vue/mods/BeamMP/index.js)
- Relevant BeamGuessr file: `mod/ui/ui-vue/mods/beamGuessr/index.js`.

BeamMP's menu integration served as a reference for the native `MainMenuButtons` event and route-registration approach. BeamGuessr uses its own launcher, diagnostics, and lifecycle logic. The exact upstream revision used during early development and the provenance of every individual adapted line have not been fully established. Preserve any applicable upstream notices, identify copied or modified portions and their original authors and revision, and satisfy the AGPL's corresponding-source obligations before distributing them. The project software license is AGPL-3.0-only; see [LICENSE](LICENSE). The license choice alone does not establish compliance or ownership.

## Runtime interfaces and optional development dependencies

| Component | Role | Upstream license or terms |
| --- | --- | --- |
| BeamNG.drive | Host game and its UI/Lua bridge | Proprietary; [BeamNG terms](https://www.beamng.com/game/terms/) |
| Vue | Host-provided Vue launcher framework | [MIT](https://github.com/vuejs/core/blob/main/LICENSE) |
| AngularJS | Host-provided legacy UI framework | [MIT](https://github.com/angular/angular.js/blob/master/LICENSE) |
| Python | Catalog importer and collector runtime | [Python license](https://docs.python.org/3/license.html) |
| Overture Maps Python client | Optional collector dependency (`2.1.1`) | [Upstream repository and license](https://github.com/OvertureMaps/overturemaps-py) |
| Shapely | Optional collector geometry dependency (`>=2,<3`) | [Upstream repository and license](https://github.com/shapely/shapely) |
| Tcl/Tk | Collector desktop interface through tkinter | [Tcl/Tk license information](https://www.tcl-lang.org/software/tcltk/license.html) |
| Lua 5.4 / Node.js | Offline regression test environments | [Lua license](https://www.lua.org/license.html) / [Node.js license](https://github.com/nodejs/node/blob/main/LICENSE) |

These tools are either supplied by the host or installed separately; the source bundle does not vendor their implementations or Python wheels. If a future installer bundles them, include the corresponding version-specific licenses and transitive dependency notices.

## Data and inspiration

- Overture Maps Foundation, OpenStreetMap contributors, TomTom and Natural Earth: see [DATA_LICENSE.md](DATA_LICENSE.md).
- Earth-provided online imagery: see [Earth's attribution list](https://github.com/TecnaGamer/BeamNG.Earth#data-sources-and-attribution). Do not redistribute cached imagery without checking its terms.
- GeoGuessr: inspiration for the location-guessing format; no affiliation is claimed.

## Release review

Before the first public release, resolve the menu-code provenance noted above, review the original named anchor inputs and verify all upstream notices. Ship the matching source, this notice and the geographic database notice with distributed builds. Keep separate data licenses intact. This file documents the known dependencies and references; it is not a completed legal audit.

- Basemap-data 2.0.0 / GSHHG / GMT: LGPL-3.0-or-later subdivision linework; see DATA_LICENSE.md and bundled license texts.
