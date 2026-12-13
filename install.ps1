param(
    [ValidateSet("codex", "claude")]
    [Parameter(Mandatory = $true)]
    [string]$Target,

    [ValidateSet("project", "personal")]
    [Parameter(Mandatory = $true)]
    [string]$Scope,

    [string]$ProjectRoot = (Get-Location).Path
)

$ErrorActionPreference = "Stop"
$Source = $PSScriptRoot

if ($Target -eq "codex") {
    $TargetRoot = if ($Scope -eq "project") { Join-Path $ProjectRoot ".agents\skills" } else { Join-Path $env:USERPROFILE ".agents\skills" }
} else {
    $TargetRoot = if ($Scope -eq "project") { Join-Path $ProjectRoot ".claude\skills" } else { Join-Path $env:USERPROFILE ".claude\skills" }
}

$Destination = Join-Path $TargetRoot "totem"
New-Item -ItemType Directory -Path $Destination -Force | Out-Null

foreach ($Name in @("SKILL.md", "README.md", "scripts")) {
    $SourcePath = Join-Path $Source $Name
    $DestinationPath = Join-Path $Destination $Name
    if (Test-Path $SourcePath) {
        if ((Get-Item $SourcePath).PSIsContainer) {
            Copy-Item $SourcePath $Destination -Recurse -Force
        } else {
            Copy-Item $SourcePath $DestinationPath -Force
        }
    }
}

Write-Host "Totem installed at: $Destination"
Write-Host "Restart the AI client or invoke the skill for this project."
