param(
    [ValidateSet("normal", "diagnostic", "both")]
    [string]$Variant = "both"
)

$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

$gwSh = @(
    "C:\Gowin_V1.9x\IDE\bin\gw_sh.exe",
    "D:\Gowin\Gowin_V1.9.11.03_Education_x64\IDE\bin\gw_sh.exe"
) | Where-Object { Test-Path $_ } | Select-Object -First 1

if (-not $gwSh) {
    $gwSh = Get-ChildItem "C:\Gowin*", "D:\Gowin*" -Directory -ErrorAction SilentlyContinue |
        ForEach-Object {
            Get-ChildItem $_.FullName -Filter gw_sh.exe -Recurse -ErrorAction SilentlyContinue |
                Select-Object -First 1 -ExpandProperty FullName
        } |
        Where-Object { $_ } |
        Select-Object -First 1
}

if (-not $gwSh) {
    throw "Gowin gw_sh.exe was not found."
}

$buildScriptPath = Join-Path $PSScriptRoot "build.tcl"
$backupPath = Join-Path $PSScriptRoot ".build.tcl.build-backup"
$outputPath = Join-Path $PSScriptRoot "impl\pnr\MSXnanoTANG20K.fs"

function Build-Variant([string]$Name) {
    $buildScript = Get-Content $buildScriptPath -Raw
    $buildScript = $buildScript.Replace("add_file top_normal.v", "add_file top_$Name.v")
    $buildScript = $buildScript.Replace("add_file top_diagnostic.v", "add_file top_$Name.v")
    Set-Content -Path $buildScriptPath -Value $buildScript -NoNewline

    Write-Host "Building $Name firmware..."
    & $gwSh $buildScriptPath
    if ($LASTEXITCODE -ne 0) {
        throw "Gowin build failed for $Name with exit code $LASTEXITCODE."
    }
    if (-not (Test-Path $outputPath)) {
        throw "Gowin build did not produce $outputPath."
    }

    $destination = Join-Path $PSScriptRoot "impl\pnr\MSXnano_$Name.fs"
    Copy-Item $outputPath $destination -Force
    Write-Host "Created $destination"
}

Copy-Item $buildScriptPath $backupPath -Force
try {
    if ($Variant -eq "both") {
        Build-Variant "normal"
        Build-Variant "diagnostic"
    } else {
        Build-Variant $Variant
    }
}
finally {
    Copy-Item $backupPath $buildScriptPath -Force
    Remove-Item $backupPath -Force
}
