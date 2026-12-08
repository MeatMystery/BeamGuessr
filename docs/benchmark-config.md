# BeamGuessr benchmark configuration guide

Supported by BeamGuessr 0.2.52 or newer. Configuration codes describe how to test, whereas BG1/BG2/BG3 game seeds describe the game and its locations. A BGS1 code is `BGS1:` followed by compact JSON; there is no compression, checksum or encryption. Plain JSON is also accepted. You can create these configurations in the Benchmark app, a text editor, or with a script/assistant.

## Import and export

1. Launch Earth and open the BeamGuessr configuration lobby; add BeamGuessr Benchmark and Debug to the UI.
2. Select Comparison suite, then scroll to Configuration import / export. Paste the entire JSON object or BGS1 code and click Import. Import validates the schema and replaces the editable suite configuration; it does not start a run. Engine-side validation checks the actual catalog when Start suite is pressed.
3. Inspect the planned order, cases and shared settings. Set the Resource Monitor recording before starting. Click Start suite.
4. To save a configuration, use Export JSON for editable text or Export code for a single-line BGS1 string. Select all and copy it. Save it as a text/JSON file if desired. The suite manifest also contains a reusable `configuration` object with resolved per-case settings.

Fixed mode with no embedded game seed requires importing the desired game seed through the gameplay lobby first. Generated modes and embedded seeds require only the lobby. A separate game seed is not needed.

## Ready-to-use examples

- [Paired cache comparison](benchmark-configs/paired-cache-comparison.json): Off, Medium, High; two passes on two shared generated seeds, five rounds per game (30 loads).
- [Random general performance](benchmark-configs/random-performance.json): five independent generated games, three rounds per game (15 loads), Medium only, Quick timing.
- [Cache radius comparison](benchmark-configs/cache-radius-comparison.json): compare 1, 2 and 3 km data caching using one embedded five-round game seed.

## Schema 1

Minimal example (one case, one generated game):

```json
{
  "schema": 1,
  "seedPolicy": "random",
  "locationRng": 12345,
  "region": "world",
  "rounds": 3,
  "timingPreset": "quick",
  "cases": [{"label": "Medium", "mode": "data"}]
}
```

Equivalent compact code:

```text
BGS1:{"schema":1,"seedPolicy":"random","locationRng":12345,"region":"world","rounds":3,"timingPreset":"quick","cases":[{"label":"Medium","mode":"data"}]}
```

JSON keys are case sensitive. Unknown fields or invalid values are rejected. Use integers for all numeric fields and literal JSON booleans for switches. `schema` and `cases` are required. All other top-level fields are optional.

| Top-level field | Values / default | Purpose |
|---|---|---|
| `schema` | 1 (required) | Configuration format version |
| `cases` | 1–15 objects (required) | Ordered test cases; total games including repeats cannot exceed 15 |
| `defaults` | object; see below | Shared benchmark settings |
| `timingPreset` | `smoke`, `quick`, `standard`, `extended`; default standard | Applies preset timings before explicit defaults |
| `repeats` | 1–5; default 1 | Number of complete passes through the case list |
| `rotate` | true/false; default true | Shift case order by one for each subsequent pass |
| `gap` | 0–600 s; default 15 | Between-game pause |
| `autoSave` | true/false; default true | Save JSON reports and summary |
| `seedPolicy` | `fixed`, `paired`, `random`, `listed`; default fixed | How each game's locations are selected |
| `locationRng` | 1–2147483646; default 1729 | Independent RNG for generated locations |
| `region` | `world`, `na`, `sa`, `eu`, `af`, `as`, `oc`, a catalog `country:...` ID, or a supported `state:xx` ID (v0.2.54+); default world | Generated road location pool |
| `rounds` | 1, 3, 5, 10; default 5 | Rounds per generated game; explicit seeds retain their own round count |
| `gameSeeds` | array of BG1/BG2/BG3 strings; default [] | Fixed: zero or one; listed: one per planned game; generated policies: empty |

### Shared defaults and individual cases

Every case must contain `label` (1–60 ASCII letters/digits/spaces/periods/underscores/hyphens) and `mode`. All other fields may be omitted to inherit the shared defaults. Values resolve in this order: built-in defaults → timing preset → `defaults` → individual case. The case mode is always explicit; the shared mode is used by the UI as the starting value for new cases.

| Field | Values | Built-in default |
|---|---|---|
| `mode` | `off`, `data` (Medium), `world` (High) | data |
| `radius` | 1, 2, 3, 5 km | 1 |
| `delay` | 0, 5, 15, 30 s | 0 |
| `drive` | 10–1500 s per playable round | 180 |
| `lobby` | 0–600 s after lobby readiness | 120 |
| `results` | 0–120 s between rounds | 15 |
| `timeout` | 60–3600 s loading watchdog | 900 |
| `driveMode` | `random` (AI random routes), `stationary` | random |
| `speed` | 5–120 km/h requested AI cap | 50 |
| `guessSeed` | 1–2147483646 | 1729 |

Example of a case override: `{"label":"High 2km delayed","mode":"world","radius":2,"delay":15}`. Two cases may use the same mode, e.g. to compare radius or delay. Prefer unique descriptive labels for reports.

| Preset | Lobby | Drive per round | Results | Watchdog |
|---|---:|---:|---:|---:|
| Smoke | 0 s | 10 s | 0 s | 900 s |
| Quick | 15 s | 30 s | 5 s | 900 s |
| Standard | 120 s | 180 s | 15 s | 900 s |
| Extended | 180 s | 300 s | 30 s | 1800 s |

Presets change dwell time, not the Earth readiness gate or simulation speed. Smoke is a functional test with very little pre-cache opportunity. Quick is useful for broad initial screening; Standard is better for tests of active pre-caching. A shorter imported game timer can cap the requested drive duration. The All preset buttons clear individual case timing overrides; normal preset buttons change shared values only.

## Location strategies and reproducibility

- `fixed`: Every case uses the same game seed. Optional `gameSeeds: ["BG3:..."]` makes the configuration self-contained; otherwise import the seed through the main lobby.
- `paired`: Generate a road seed for each pass; all cases in that pass use exactly the same coordinate sequence. A repeat generates a new sample. Good for comparing settings across multiple environments.
- `random`: Generate a new road sample for every game, suitable for measuring general performance. Different games may overlap by chance, especially with small regional pools; within a game, points are sampled without replacement until the regional pool is exhausted.
- `listed`: Supply an array of exactly `cases.length * repeats` BG1/BG2/BG3 codes in final execution order, including rotation. Each code determines that game's gameplay configuration and ordered coordinates. Cache and benchmark overrides still apply. Use `rotate:false` for the simplest mapping.

Generated policies use the catalog's deterministic order and a separate Park–Miller location RNG. They use Easy-like road-only gameplay defaults (25-minute timer, 57 km driving allowance, road-only, resets/freecam enabled). The benchmark's requested round time usually ends rounds earlier. Change the RNG to sample a different sequence; keep the same RNG, region, case count, repeats, round count and catalog version to reproduce a sequence. The separate guess RNG does not control location sampling or vehicle AI path. Neither a random sample nor a different RNG is guaranteed to be statistically representative of all road conditions. Catalog ordering changes can change generated locations; archived exact game seeds are the authoritative replay inputs.

All games share one Earth session, existing disk cache, memory conditions, and the selected vehicle. Rotation does not eliminate order effects. For isolated fresh-launch/cold-cache tests, run separate sessions with controlled caches. Use paired mode for comparisons, random mode for broader coverage, and explicit lists for targeted regression locations.

## Reports

With auto-save enabled, `settings/beamguessr/benchmarks/suite-<id>/summary.json` and `run-NN-MODE.json` are written beneath the BeamNG user folder. The manifest contains `configuration`, `casePlan`, per-game statistics and seed groups. Each run archive contains its exact input seed, completed seed when available, case settings, location RNG, timing and resource-correlation timestamps. Open individual archives through Debug. Coordinate data may reveal locations; review reports before sharing. The external Resource Monitor is a separate tool and must be started/stopped manually.
