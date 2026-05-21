# AI 第二大脑 — Windows 一键安装脚本
$ErrorActionPreference = "Stop"

Write-Host "=== AI 第二大脑 — 一键安装脚本 ===" -ForegroundColor Cyan
Write-Host ""

# Step 1: 检查 Python
Write-Host "[1/5] 检查 Python..." -ForegroundColor Yellow
try {
    $pyVer = python --version 2>&1
    Write-Host "  ✓ $pyVer" -ForegroundColor Green
} catch {
    Write-Host "  错误: 未找到 Python。请先安装 Python 3.10+" -ForegroundColor Red
    Write-Host "  下载: https://www.python.org/downloads/" -ForegroundColor Red
    exit 1
}

# Step 2: 安装 notebooklm-mcp-cli
Write-Host "[2/5] 安装 notebooklm-mcp-cli..." -ForegroundColor Yellow
$nlmExists = Get-Command nlm -ErrorAction SilentlyContinue
if ($nlmExists) {
    $nlmVer = nlm --version 2>&1 | Select-Object -First 1
    Write-Host "  ✓ 已安装: $nlmVer" -ForegroundColor Green
} else {
    pip install notebooklm-mcp-cli
    Write-Host "  ✓ 安装完成" -ForegroundColor Green
}

# Step 3: 登录 Google
Write-Host "[3/5] 检查 Google 登录状态..." -ForegroundColor Yellow
nlm login --check 2>$null
if ($LASTEXITCODE -eq 0) {
    Write-Host "  ✓ 已登录" -ForegroundColor Green
} else {
    Write-Host "  需要登录 Google 账号，即将打开浏览器..." -ForegroundColor Yellow
    nlm login
}

# Step 4: 注册 MCP Server
Write-Host "[4/5] 注册 MCP Server 到 Claude Code..." -ForegroundColor Yellow
nlm setup add claude-code
Write-Host "  ✓ 注册完成" -ForegroundColor Green

# Step 5: 复制配置文件
Write-Host "[5/5] 初始化配置文件..." -ForegroundColor Yellow
$repoDir = Split-Path -Parent $PSScriptRoot
if (-not (Test-Path "$repoDir\CONFIG.md")) {
    Copy-Item "$repoDir\CONFIG.example.md" "$repoDir\CONFIG.md"
    Write-Host "  ✓ 已创建 CONFIG.md，请编辑填入你的 vault_path 和 notebook_id" -ForegroundColor Green
} else {
    Write-Host "  ✓ CONFIG.md 已存在，跳过" -ForegroundColor Green
}

# 创建符号链接
$skillsDir = "$env:USERPROFILE\.claude\skills"
$skillLink = "$skillsDir\AI第二大脑"

if (Test-Path $skillsDir) {
    if (Test-Path $skillLink) {
        Write-Host "  ✓ skills 链接已存在: $skillLink" -ForegroundColor Green
    } else {
        cmd /c mklink /D "$skillLink" "$repoDir"
        Write-Host "  ✓ 已创建符号链接: $skillLink" -ForegroundColor Green
    }
} else {
    Write-Host "  提示: $skillsDir 不存在，请手动链接:" -ForegroundColor Yellow
    Write-Host "    mklink /D `"$skillLink`" `"$repoDir`"" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "=== 安装完成 ===" -ForegroundColor Cyan
Write-Host ""
Write-Host "接下来："
Write-Host "  1. 编辑 CONFIG.md 填入你的 vault_path 和 notebook_id"
Write-Host "  2. 在 Obsidian vault 中创建 research/ projects/ inbox/ daily-notes/ templates/ 目录"
Write-Host "  3. 在 vault 根目录创建 context.md"
Write-Host ""
Write-Host "故障排查: nlm doctor" -ForegroundColor Cyan
