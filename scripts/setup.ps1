# AI 第二大脑 — Windows 一键安装脚本
# 需要管理员权限运行（符号链接需要）
$ErrorActionPreference = "Stop"

Write-Host "=== AI 第二大脑 — 一键安装脚本 ===" -ForegroundColor Cyan
Write-Host ""

# Step 1: 检查 Python
Write-Host "[1/6] 检查 Python..." -ForegroundColor Yellow
try {
    $pyVer = python --version 2>&1
    Write-Host "  ✓ $pyVer" -ForegroundColor Green
} catch {
    Write-Host "  错误: 未找到 Python。请先安装 Python 3.10+" -ForegroundColor Red
    Write-Host "  下载: https://www.python.org/downloads/" -ForegroundColor Red
    exit 1
}

# Step 2: 安装 notebooklm-mcp-cli
Write-Host "[2/6] 安装 notebooklm-mcp-cli..." -ForegroundColor Yellow
$nlmExists = Get-Command nlm -ErrorAction SilentlyContinue
if ($nlmExists) {
    $nlmVer = nlm --version 2>&1 | Select-Object -First 1
    Write-Host "  ✓ 已安装: $nlmVer" -ForegroundColor Green
} else {
    pip install notebooklm-mcp-cli
    Write-Host "  ✓ 安装完成" -ForegroundColor Green
}

# Step 3: 登录 Google
Write-Host "[3/6] 检查 Google 登录状态..." -ForegroundColor Yellow
nlm login --check 2>$null
if ($LASTEXITCODE -eq 0) {
    Write-Host "  ✓ 已登录" -ForegroundColor Green
} else {
    Write-Host "  需要登录 Google 账号，即将打开浏览器..." -ForegroundColor Yellow
    nlm login
}

# Step 4: 注册 MCP Server
Write-Host "[4/6] 注册 MCP Server 到 Claude Code..." -ForegroundColor Yellow
nlm setup add claude-code
Write-Host "  ✓ 注册完成" -ForegroundColor Green

# Step 5: 复制配置文件 + 创建符号链接
Write-Host "[5/6] 初始化配置文件..." -ForegroundColor Yellow
$repoDir = Split-Path -Parent $PSScriptRoot
if (-not (Test-Path "$repoDir\CONFIG.md")) {
    Copy-Item "$repoDir\CONFIG.example.md" "$repoDir\CONFIG.md"
    Write-Host "  ✓ 已创建 CONFIG.md，请编辑填入你的 vault_path 和 notebook_id" -ForegroundColor Green
} else {
    Write-Host "  ✓ CONFIG.md 已存在，跳过" -ForegroundColor Green
}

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

# Step 6: 创建 Obsidian vault 目录结构
Write-Host "[6/6] 创建 Obsidian vault 目录..." -ForegroundColor Yellow
if (Test-Path "$repoDir\CONFIG.md") {
    $configContent = Get-Content "$repoDir\CONFIG.md" -Raw
    if ($configContent -match "vault_path\s*=\s*(.+)") {
        $vaultPath = $Matches[1].Trim()
        if ($vaultPath -and $vaultPath -ne "C:/Users/你的用户名/Documents/你的vault名") {
            foreach ($dir in @("research", "projects", "inbox", "daily-notes", "templates")) {
                New-Item -ItemType Directory -Force -Path "$vaultPath\$dir" | Out-Null
            }
            if (-not (Test-Path "$vaultPath\context.md")) {
                Set-Content -Path "$vaultPath\context.md" -Value "# 流水线上下文`n`n> 本文件由 AI 第二大脑 skill 自动维护，记录每次学习/输出的进度。"
            }
            Write-Host "  ✓ 已创建 vault 目录结构: $vaultPath" -ForegroundColor Green
        } else {
            Write-Host "  ⚠ 请先编辑 CONFIG.md 填入 vault_path，然后重新运行脚本" -ForegroundColor Yellow
        }
    } else {
        Write-Host "  ⚠ CONFIG.md 中未找到 vault_path" -ForegroundColor Yellow
    }
} else {
    Write-Host "  ⚠ CONFIG.md 不存在，跳过 vault 目录创建" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "=== 安装完成 ===" -ForegroundColor Cyan
Write-Host ""
Write-Host "接下来："
Write-Host "  1. 编辑 CONFIG.md 填入你的 vault_path 和 notebook_id"
Write-Host "  2. 如果 vault 目录未自动创建，手动创建 research/ projects/ inbox/ 等目录"
Write-Host ""
Write-Host "遇到任何问题先跑: nlm doctor" -ForegroundColor Cyan
