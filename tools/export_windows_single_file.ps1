param(
    [string]$GodotConsoleExe = (Join-Path $PSScriptRoot '..\Godot_v4.7.2-stable_win64_console.exe')
)

$ErrorActionPreference = 'Stop'
$projectRoot = Split-Path -Parent $PSScriptRoot
$godotPath = [IO.Path]::GetFullPath($GodotConsoleExe)

if (-not (Test-Path -LiteralPath $godotPath -PathType Leaf)) {
    throw "Godot 4.7.2 standard console executable not found: $godotPath"
}

$stagingPath = Join-Path $env:TEMP ("EchoesAtticWindows-" + [guid]::NewGuid().ToString('N'))
$stagedOutputDir = Join-Path $stagingPath 'build\Windows'
$stagedExe = Join-Path $stagedOutputDir 'Echoes_of_the_Attic.exe'
$outputDir = Join-Path $projectRoot 'build\Windows'
$outputExe = Join-Path $outputDir 'Echoes_of_the_Attic.exe'
$obsoleteDotnetData = Join-Path $outputDir 'data_Echoes_of_the_Attic_windows_x86_64'

try {
    New-Item -ItemType Directory -Path $stagingPath | Out-Null

    foreach ($directory in @('assets', 'audio', 'scenes', 'scripts')) {
        $source = Join-Path $projectRoot $directory
        if (-not (Test-Path -LiteralPath $source -PathType Container)) {
            throw "Required game resource directory not found: $source"
        }

        Copy-Item -LiteralPath $source -Destination (Join-Path $stagingPath $directory) -Recurse
    }

    Copy-Item -LiteralPath (Join-Path $projectRoot 'export_presets.cfg') -Destination $stagingPath

    $projectConfigPath = Join-Path $projectRoot 'project.godot'
    $projectConfig = [IO.File]::ReadAllText($projectConfigPath)
    $dotnetFeatures = 'config/features=PackedStringArray("4.7", "C#", "GL Compatibility")'
    if (-not $projectConfig.Contains($dotnetFeatures)) {
        throw 'Expected .NET project feature declaration was not found in project.godot.'
    }

    $projectConfig = $projectConfig.Replace(
        $dotnetFeatures,
        'config/features=PackedStringArray("4.7", "GL Compatibility")'
    )

    foreach ($section in @('dotnet', 'editor_plugins')) {
        $sectionPattern = "(?ms)^\[$section\]\r?\n.*?(?=^\[|\z)"
        if ($projectConfig -notmatch $sectionPattern) {
            throw "Expected [$section] section was not found in project.godot."
        }

        $projectConfig = [regex]::Replace($projectConfig, $sectionPattern, '', 1)
    }

    [IO.File]::WriteAllText(
        (Join-Path $stagingPath 'project.godot'),
        $projectConfig,
        [Text.UTF8Encoding]::new($false)
    )
    New-Item -ItemType Directory -Path $stagedOutputDir -Force | Out-Null

    & $godotPath --headless --path $stagingPath --export-release 'Windows Desktop' $stagedExe
    if ($LASTEXITCODE -ne 0) {
        throw "Godot export failed with exit code $LASTEXITCODE."
    }
    if (-not (Test-Path -LiteralPath $stagedExe -PathType Leaf)) {
        throw "Godot did not create the expected executable: $stagedExe"
    }

    $stagedEntries = @(Get-ChildItem -LiteralPath $stagedOutputDir -Force)
    if ($stagedEntries.Count -ne 1 -or $stagedEntries[0].Name -ne 'Echoes_of_the_Attic.exe') {
        throw 'The staged export contains files in addition to the single executable.'
    }

    New-Item -ItemType Directory -Path $outputDir -Force | Out-Null
    if (Test-Path -LiteralPath $obsoleteDotnetData) {
        Remove-Item -LiteralPath $obsoleteDotnetData -Recurse -Force
    }

    $unexpectedEntries = @(Get-ChildItem -LiteralPath $outputDir -Force | Where-Object Name -ne 'Echoes_of_the_Attic.exe')
    if ($unexpectedEntries.Count -gt 0) {
        $names = ($unexpectedEntries | ForEach-Object Name) -join ', '
        throw "Unexpected files in the Windows output directory: $names"
    }

    Copy-Item -LiteralPath $stagedExe -Destination $outputExe -Force
    Write-Output "Created single-file Windows build: $outputExe"
}
finally {
    if (Test-Path -LiteralPath $stagingPath) {
        Remove-Item -LiteralPath $stagingPath -Recurse -Force
    }
}
