param(
    [Parameter(Mandatory=$true)][string]$IniPath,
    [Parameter(Mandatory=$true)][string]$ModListPath
)
$ErrorActionPreference = 'Stop'
if (-not (Test-Path -LiteralPath $ModListPath)) { throw "Mod list not found: $ModListPath" }
$entries = @(Get-Content -LiteralPath $ModListPath | ForEach-Object { $_.Trim() } | Where-Object { $_ -and -not $_.StartsWith('#') })
$workshop = [System.Collections.Generic.List[string]]::new()
$mods = [System.Collections.Generic.List[string]]::new()
foreach ($entry in $entries) {
    $parts = $entry -split '\|', 2
    if ($parts.Count -ne 2 -or [string]::IsNullOrWhiteSpace($parts[0]) -or [string]::IsNullOrWhiteSpace($parts[1])) {
        throw "Invalid line '$entry'. Use WorkshopID|ModID (one mod per line)."
    }
    $id = $parts[0].Trim(); $mod = $parts[1].Trim()
    if ($id -notmatch '^\d+$') { throw "Workshop ID must be numeric: $id" }
    if (-not $workshop.Contains($id)) { $workshop.Add($id) }
    if (-not $mods.Contains($mod)) { $mods.Add($mod) }
}
$lines = [System.Collections.Generic.List[string]]::new()
$lines.AddRange([string[]](Get-Content -LiteralPath $IniPath))
function Set-IniValue([string]$Key, [string]$Value) {
    $pattern = '^\s*' + [regex]::Escape($Key) + '\s*='
    $found = $false
    for ($i = 0; $i -lt $lines.Count; $i++) {
        if ($lines[$i] -match $pattern) { $lines[$i] = "$Key=$Value"; $found = $true; break }
    }
    if (-not $found) { $lines.Add("$Key=$Value") }
}
Set-IniValue 'WorkshopItems' ($workshop -join ';')
# Build 42 server INI entries use a leading backslash for each mod identifier.
$build42Mods = @($mods | ForEach-Object { if ($_.StartsWith('\')) { $_ } else { "\$_" } })
Set-IniValue 'Mods' ($build42Mods -join ';')
$backup = "$IniPath.bak"
if (Test-Path -LiteralPath $backup) {
    $stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
    $backup = "$IniPath.$stamp.bak"
}
Copy-Item -LiteralPath $IniPath -Destination $backup
Set-Content -LiteralPath $IniPath -Value $lines -Encoding UTF8
Write-Host "Updated WorkshopItems ($($workshop.Count)) and Mods ($($mods.Count)). Backup: $backup"
