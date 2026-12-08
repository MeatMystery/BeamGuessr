# Optional Windows resource sampler

Run separately from BeamNG.drive. Not required to play. No files are written by the mod itself; no data is uploaded by the sampler. Windows 11 PowerShell runtime verification is pending.

1. Extract the source archive, open PowerShell in its `tools/diagnostics` folder, and run `.\Measure-BeamGuessr.ps1` (see command below). If local policy prevents script execution, use Resource Monitor instead; the sampler does not change execution policy.
2. Start before launching BeamGuessr, play the benchmark, and stop with Ctrl+C after the final results.
3. Copy the BeamGuessr Debug loading report and share the CSV files after reviewing them. Match `unix_seconds` to each profile's UTC start/end.

```powershell
.\Measure-BeamGuessr.ps1 -IntervalSeconds 5 -IncludeNetwork
```

The sampler matches process names beginning with BeamNG, earthd, earthfast, or beamngearth, ignoring case. Check Task Manager > Details for other Earth workers; add their exact executable base names (without `.exe`) with `-AdditionalProcessNames @('name1','name2')`. Avoid selecting generic Python names unless you know that only Earth uses them. Separate process rows allow you to inspect main game and Earth workers individually. A bounded run is available via `-DurationSeconds 1800`; otherwise stop manually.

- `processes.csv`: per-PID working set (resident memory, shared pages can overlap), private committed memory, cumulative CPU seconds, and sampled CPU percentage normalized to the machine's logical processors. First CPU rate is blank, not zero.
- `system.csv`: free/total physical RAM and count of matched processes. An absent process file or zero matches means no matching process was observed.
- `network-interfaces.csv` (optional): cumulative adapter bytes and sampled rates. These are whole-interface counters including other applications; **not** per-process network traffic. Do not sum across virtual and physical adapters. Session-local adapter IDs do not identify devices. First/reset rates are blank. No IP addresses or packet contents are recorded.

For per-application network rates, open Windows Resource Monitor (`resmon.exe`), Network tab, and inspect BeamNG/Earth processes by PID. Earth also reports per-provider download request counts and MB in its own server logs (availability varies by version). Neither the sampler nor BeamGuessr accesses these logs automatically. Do not interpret disk I/O as network traffic.

The sampler is optional development tooling, with no administrative privileges required for ordinary process memory sampling. Missing/inaccessible counters are omitted. All files remain local unless you choose to share them.
