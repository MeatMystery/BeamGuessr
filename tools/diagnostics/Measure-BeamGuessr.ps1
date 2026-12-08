# Optional, local-only Windows performance sampler. Run manually outside the game.
[CmdletBinding()]
param(
    [ValidateRange(2,60)][int]$IntervalSeconds = 5,
    [string]$OutputDirectory = (Join-Path (Get-Location) ('beamguessr-diagnostics-' + [DateTime]::UtcNow.ToString('yyyyMMdd-HHmmss'))),
    [string[]]$AdditionalProcessNames = @(),
    [switch]$IncludeNetwork,
    [ValidateRange(0,86400)][int]$DurationSeconds = 0
)
$ErrorActionPreference = 'Stop'
New-Item -ItemType Directory -Path $OutputDirectory -Force | Out-Null
$procFile = Join-Path $OutputDirectory 'processes.csv'
$sysFile = Join-Path $OutputDirectory 'system.csv'
$netFile = Join-Path $OutputDirectory 'network-interfaces.csv'
if ((Test-Path $procFile) -or (Test-Path $sysFile) -or (Test-Path $netFile)) { throw 'Choose a new output directory; refusing to append to an older session.' }
function Write-Rows($rows, $path) {
    if (@($rows).Count -gt 0) { $rows | Export-Csv -LiteralPath $path -NoTypeInformation -Append -Encoding UTF8 }
}
$timer = [Diagnostics.Stopwatch]::StartNew()
$logical = [Environment]::ProcessorCount
$previous = @{}
$previousNetwork = @{}
$adapterIds = @{}
Write-Host "Sampling every $IntervalSeconds seconds. Press Ctrl+C to stop. Files: $OutputDirectory"
while ($DurationSeconds -eq 0 -or $timer.Elapsed.TotalSeconds -lt $DurationSeconds) {
    $t = [DateTimeOffset]::UtcNow
    $epoch = $t.ToUnixTimeMilliseconds() / 1000.0
    $elapsed = $timer.Elapsed.TotalSeconds
    $next = @{}
    $rows = @(Get-Process | Where-Object { $_.ProcessName -match '^(BeamNG|earthd|earthfast|beamng.?earth)' -or $_.ProcessName -in $AdditionalProcessNames } | ForEach-Object {
        try {
            $p = $_
            $start = $p.StartTime.ToUniversalTime().Ticks
            $key = "$($p.Id):$start"
            $cpu = $p.TotalProcessorTime.TotalSeconds
            $pct = $null
            if ($previous.ContainsKey($key)) {
                $old = $previous[$key]
                if ($elapsed -gt $old.elapsed -and $cpu -ge $old.cpu) { $pct = [Math]::Round(100 * ($cpu-$old.cpu)/($elapsed-$old.elapsed)/$logical, 2) }
            }
            $next[$key] = @{cpu=$cpu;elapsed=$elapsed}
            [pscustomobject]@{utc=$t.ToString('o');unix_seconds=$epoch;process=$p.ProcessName;pid=$p.Id;working_set_MiB=[Math]::Round($p.WorkingSet64/1MB,2);private_MiB=[Math]::Round($p.PrivateMemorySize64/1MB,2);cpu_seconds=[Math]::Round($cpu,3);cpu_percent_machine=$pct}
        } catch { # Process can exit during enumeration; do not report missing values as zero.
        }
    })
    $previous = $next
    Write-Rows $rows $procFile
    $free = $null; $total = $null
    try { $os = Get-CimInstance Win32_OperatingSystem; $free = [Math]::Round($os.FreePhysicalMemory/1024,2); $total = [Math]::Round($os.TotalVisibleMemorySize/1024,2) } catch { }
    Write-Rows @([pscustomobject]@{utc=$t.ToString('o');unix_seconds=$epoch;matched_processes=$rows.Count;free_physical_MiB=$free;total_physical_MiB=$total}) $sysFile
    if ($IncludeNetwork) {
        try {
            $netTime = [DateTimeOffset]::UtcNow; $netElapsed = $timer.Elapsed.TotalSeconds; $netNext = @{}
            # Whole adapter traffic only. No endpoint, packet contents, or per-process attribution.
            $netRows = @(Get-NetAdapterStatistics -ErrorAction Stop | ForEach-Object {
                $n = $_; if ($null -eq $n.ReceivedBytes -or $null -eq $n.SentBytes) { return }; $key = [string]$n.Name; $rx = [double]$n.ReceivedBytes; $tx = [double]$n.SentBytes
                $rxRate = $null; $txRate = $null
                if ($previousNetwork.ContainsKey($key)) {
                    $old = $previousNetwork[$key]; $dt = $netElapsed-$old.elapsed
                    if ($dt -gt 0 -and $rx -ge $old.rx -and $tx -ge $old.tx) { $rxRate=[Math]::Round(($rx-$old.rx)/$dt/1MB,3); $txRate=[Math]::Round(($tx-$old.tx)/$dt/1MB,3) }
                }
                $netNext[$key]=@{rx=$rx;tx=$tx;elapsed=$netElapsed}
                if (-not $adapterIds.ContainsKey($key)) { $adapterIds[$key]=$adapterIds.Count+1 }
                [pscustomobject]@{utc=$netTime.ToString('o');unix_seconds=$netTime.ToUnixTimeMilliseconds()/1000.0;interface_id=$adapterIds[$key];received_bytes=$rx;sent_bytes=$tx;received_MiB_per_s=$rxRate;sent_MiB_per_s=$txRate}
            })
            $previousNetwork=$netNext
            Write-Rows $netRows $netFile
        } catch { Write-Warning 'Network adapter statistics unavailable; no network sample recorded.'; $previousNetwork=@{} }
    }
    Start-Sleep -Seconds $IntervalSeconds
}
