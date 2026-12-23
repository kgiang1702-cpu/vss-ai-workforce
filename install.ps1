<#
.SYNOPSIS
    VSS LABEL AI Operating System — 1-Click Installer & Rollback (Windows PowerShell)
.DESCRIPTION
    Tự động phát hiện các nền tảng AI đang cài trên máy (Antigravity, Claude Code, GPT Codex, Cursor),
    sao lưu bản cũ (hỗ trợ -Rollback), và cài đồng bộ toàn bộ System Skills (skills/*) + Task Skills (task-skills/*/*)
    mà KHÔNG bao giờ ghi đè local_profile.md.
.EXAMPLE
    .\install.ps1 -DryRun
    .\install.ps1
    .\install.ps1 -Rollback
#>
param(
    [switch]$DryRun,
    [switch]$Rollback
)

$ErrorActionPreference = "Stop"
$RepoRoot   = $PSScriptRoot
$BackupRoot = Join-Path $env:USERPROFILE ".vss-ai-workforce-backups"
$Version    = (Get-Content -LiteralPath (Join-Path $RepoRoot "VERSION") -Raw).Trim()

# Auto-detect installed AI Agent skill directories
$Candidates = @(
    @{ Name = "Antigravity"; Path = (Join-Path $env:USERPROFILE ".gemini\config\skills") },
    @{ Name = "Claude Code"; Path = (Join-Path $env:USERPROFILE ".claude\skills") },
    @{ Name = "GPT Codex";   Path = (Join-Path $env:USERPROFILE ".codex\skills") },
    @{ Name = "Cursor";      Path = (Join-Path $env:USERPROFILE ".cursor\skills") }
)

$ActiveTargets = @()
foreach ($c in $Candidates) {
    $parentDir = Split-Path -Parent $c.Path
    if (Test-Path -LiteralPath $parentDir) {
        $ActiveTargets += $c
    }
}

if ($ActiveTargets.Count -eq 0) {
    Write-Warning "Khong tim thay thu muc cau hinh Antigravity / Claude / Codex / Cursor nao tren may nay."
    exit 1
}

if ($Rollback) {
    if (-not (Test-Path -LiteralPath $BackupRoot)) {
        Write-Error "Khong co ban sao luu nao de Rollback tai $BackupRoot"
        exit 1
    }
    $latest = Get-ChildItem -LiteralPath $BackupRoot -Directory | Sort-Object Name -Descending | Select-Object -First 1
    if (-not $latest) {
        Write-Error "Khong tim thay thu muc backup hop le trong $BackupRoot"
        exit 1
    }
    Write-Output "Dang Rollback tu ban sao luu: $($latest.FullName)"
    foreach ($t in $ActiveTargets) {
        $bakTarget = Join-Path $latest.FullName ($t.Name -replace '\s+', '_')
        if (Test-Path -LiteralPath $bakTarget) {
            Get-ChildItem -LiteralPath $bakTarget -Directory | ForEach-Object {
                $dst = Join-Path $t.Path $_.Name
                if (Test-Path -LiteralPath $dst) { Remove-Item -LiteralPath $dst -Recurse -Force }
                Copy-Item -LiteralPath $_.FullName -Destination $dst -Recurse -Force
                Write-Output "  [RESTORED] $($t.Name): $($_.Name)"
            }
        }
    }
    Write-Output "ROLLBACK_SUCCESS"
    exit 0
}

# Collect all valid skill folders from skills/* and task-skills/*/*
$SkillFolders = @()
$CoreDir = Join-Path $RepoRoot "skills"
if (Test-Path -LiteralPath $CoreDir) {
    Get-ChildItem -LiteralPath $CoreDir -Directory | Where-Object { Test-Path (Join-Path $_.FullName "SKILL.md") } | ForEach-Object {
        $SkillFolders += $_
    }
}
$TaskDir = Join-Path $RepoRoot "task-skills"
if (Test-Path -LiteralPath $TaskDir) {
    Get-ChildItem -LiteralPath $TaskDir -Directory | ForEach-Object {
        Get-ChildItem -LiteralPath $_.FullName -Directory -ErrorAction SilentlyContinue | Where-Object { Test-Path (Join-Path $_.FullName "SKILL.md") } | ForEach-Object {
            $SkillFolders += $_
        }
    }
}

Write-Output "=== VSS AI OPERATING SYSTEM INSTALLER (v$Version) ==="
Write-Output "Phat hien $($SkillFolders.Count) skills: $(($SkillFolders | ForEach-Object { $_.Name }) -join ', ')"
Write-Output "Phat hien $($ActiveTargets.Count) nen tang AI: $(($ActiveTargets | ForEach-Object { $_.Name }) -join ', ')"

if ($DryRun) {
    Write-Output "[DRY-RUN] Khong thay doi file nao. Bo -DryRun de cai dat that."
    exit 0
}

# Create timestamped backup before overwriting any existing skill
$ts = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"
$sessionBackup = Join-Path $BackupRoot $ts
New-Item -ItemType Directory -Force -Path $sessionBackup | Out-Null

foreach ($t in $ActiveTargets) {
    if (-not (Test-Path -LiteralPath $t.Path)) {
        New-Item -ItemType Directory -Force -Path $t.Path | Out-Null
    }
    $bakTarget = Join-Path $sessionBackup ($t.Name -replace '\s+', '_')
    New-Item -ItemType Directory -Force -Path $bakTarget | Out-Null

    foreach ($sf in $SkillFolders) {
        $dst = Join-Path $t.Path $sf.Name
        if (Test-Path -LiteralPath $dst) {
            Copy-Item -LiteralPath $dst -Destination (Join-Path $bakTarget $sf.Name) -Recurse -Force
            Remove-Item -LiteralPath $dst -Recurse -Force
        }
        Copy-Item -LiteralPath $sf.FullName -Destination $dst -Recurse -Force
        Write-Output "  [INSTALLED] $($t.Name) -> $($sf.Name)"
    }
}

# Preserve local_profile.md; create reminder if not yet created
$localProfile = Join-Path $RepoRoot "local_profile.md"
if (-not (Test-Path -LiteralPath $localProfile)) {
    Write-Output "LUU Y: Ban chua tao local_profile.md. Hay copy local_profile.example.md -> local_profile.md de luu ten & giong van Zalo rieng."
} else {
    Write-Output "Da bao toan nguyen ven local_profile.md cua ban."
}

Write-Output "Backup truoc khi cai dat: $sessionBackup"
Write-Output "INSTALL_SUCCESS (v$Version)"
