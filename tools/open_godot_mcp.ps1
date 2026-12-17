$ErrorActionPreference = 'Stop'

$projectPath = $PSScriptRoot | Split-Path -Parent
$godotExe = Join-Path (Split-Path $projectPath -Parent) 'Godot_v4.7.2-stable_mono_win64\Godot_v4.7.2-stable_mono_win64\Godot_v4.7.2-stable_mono_win64.exe'
$dotnetRoot = Join-Path $env:USERPROFILE '.dotnet8'

if (-not (Test-Path -LiteralPath $godotExe)) {
    throw "Godot .NET 4.7.2 was not found: $godotExe"
}
if (-not (Test-Path -LiteralPath (Join-Path $dotnetRoot 'dotnet.exe'))) {
    throw ".NET SDK 8 local installation was not found: $dotnetRoot"
}

$env:DOTNET_ROOT = $dotnetRoot
$env:PATH = "$dotnetRoot;$env:PATH"
$env:GODOT_MCP_CONNECTION_MODE = 'Custom'
$env:GODOT_MCP_AUTH_OPTION = 'none'
$env:GODOT_MCP_START_SERVER = 'true'

$arguments = "--editor --path `"$projectPath`""
$process = Start-Process -FilePath $godotExe -ArgumentList $arguments -PassThru -WindowStyle Normal
Write-Output "Godot editor started for $projectPath (PID $($process.Id))."
