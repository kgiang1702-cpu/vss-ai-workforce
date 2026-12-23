param(
    [string]$RepoPath = (Resolve-Path (Join-Path $PSScriptRoot "..\..\..")).Path,
    [switch]$CheckOnly
)

$ErrorActionPreference = "Stop"

# Locate git executable
$gitExe = (Get-Command git -ErrorAction SilentlyContinue).Source
if (-not $gitExe) {
    foreach ($candidate in @(
        "C:\Program Files\Git\cmd\git.exe",
        "C:\Program Files\Git\bin\git.exe",
        "$env:LOCALAPPDATA\Programs\Git\cmd\git.exe"
    )) {
        if (Test-Path $candidate) { $gitExe = $candidate; break }
    }
}
if (-not $gitExe) {
    Write-Output "STATUS=NO_GIT_INSTALLED"
    Write-Output "MESSAGE=Chua cai Git tren may. Vui long tai ban moi nhat tu GitHub Private: https://github.com/kgiang1702-cpu/vss-ai-workforce"
    exit 0
}

Push-Location $RepoPath
try {
    $localVer = (Get-Content -LiteralPath (Join-Path $RepoPath "VERSION") -Raw).Trim()
    & $gitExe fetch origin --quiet 2>$null
    $remoteVer = (& $gitExe show origin/main:VERSION 2>$null).Trim()
    if (-not $remoteVer) {
        Write-Output "STATUS=OFFLINE_OR_NO_REMOTE"
        Write-Output "LOCAL_VERSION=$localVer"
        exit 0
    }

    if ($localVer -eq $remoteVer) {
        Write-Output "STATUS=UP_TO_DATE"
        Write-Output "LOCAL_VERSION=$localVer"
        Write-Output "REMOTE_VERSION=$remoteVer"
        exit 0
    }

    Write-Output "STATUS=UPDATE_AVAILABLE"
    Write-Output "LOCAL_VERSION=$localVer"
    Write-Output "REMOTE_VERSION=$remoteVer"

    if ($CheckOnly) {
        Write-Output "=== CHANGELOG_REMOTE ==="
        (& $gitExe show origin/main:CHANGELOG.md 2>$null) | Select-Object -First 25
        exit 0
    }

    $dirty = & $gitExe status --porcelain
    if ($dirty) {
        Write-Output "STATUS=LOCAL_CHANGES_BLOCKED"
        Write-Output $dirty
        exit 0
    }

    & $gitExe pull --ff-only origin main
    $skillsSrc = Join-Path $RepoPath "skills"
    $targets = @(
        (Join-Path $env:USERPROFILE ".gemini\config\skills"),
        (Join-Path $env:USERPROFILE ".claude\skills"),
        (Join-Path $env:USERPROFILE ".codex\skills")
    )
    foreach ($t in $targets) {
        if (Test-Path $t) {
            Get-ChildItem -LiteralPath $skillsSrc -Directory | ForEach-Object {
                $dst = Join-Path $t $_.Name
                Copy-Item -LiteralPath $_.FullName -Destination $dst -Recurse -Force
            }
            Write-Output "SYNCED_TO=$t"
        }
    }
    Write-Output "STATUS=UPDATED_SUCCESS"
} finally {
    Pop-Location
}
