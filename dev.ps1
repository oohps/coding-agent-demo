<#
.SYNOPSIS
XingClaw Windows 本地调试启动脚本（编程 Agent CLI 模式）
.DESCRIPTION
使用方式:
  .\dev.ps1                       # CLI 交互模式
#>
param(
    [string]$Workspace  = ".",
    [string]$LogLevel   = "debug"
)

$ErrorActionPreference = "Stop"

# 加载 .env.ps1（如果存在）
$envFile = Join-Path $PSScriptRoot ".env.ps1"
if (Test-Path $envFile) {
    Write-Host "[dev] Loading $envFile ..." -ForegroundColor Cyan
    . $envFile
}

# 确保在项目根目录
Set-Location $PSScriptRoot

# 确保已安装（开发模式）
$installed = pip show xingclaw 2>$null
if (-not $installed) {
    Write-Host "[dev] Installing xingclaw in editable mode ..." -ForegroundColor Yellow
    pip install -e ".[dev]"
}

$provider = if ($env:XINGCLAW_PROVIDER) { $env:XINGCLAW_PROVIDER } else { "anthropic" }
$modelId  = if ($env:XINGCLAW_MODEL_ID) { $env:XINGCLAW_MODEL_ID } else { "claude-sonnet-4-5" }

$pyArgs = @(
    "-m", "coding_agent",
    "--mode", "interactive",
    "--workspace", $Workspace,
    "--provider", $provider,
    "--model-id", $modelId
)

Write-Host "[dev] Starting CLI interactive mode ..." -ForegroundColor Green
Write-Host "[dev] Provider: $provider | Model: $modelId" -ForegroundColor Green
python @pyArgs
