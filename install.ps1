param(
  [switch]$Uninstall,
  [switch]$SkipDoctor
)

$ErrorActionPreference = "Stop"

$pluginSrc = Join-Path $PSScriptRoot "plugin"
$pluginDest = Join-Path $env:USERPROFILE ".gemini\config\plugins\dqtx-agy-title"

if ($Uninstall) {
  if (Test-Path $pluginDest) {
    Remove-Item -Recurse -Force $pluginDest
    Write-Host "已卸载 dqtx-agy-title：$pluginDest" -ForegroundColor Yellow
  } else {
    Write-Host "未找到已安装的 dqtx-agy-title：$pluginDest"
  }
  exit 0
}

if (-not (Test-Path (Join-Path $pluginSrc "plugin.json"))) {
  throw "未在 $pluginSrc 找到 plugin.json"
}

$pluginsRoot = Split-Path $pluginDest -Parent
if (-not (Test-Path $pluginsRoot)) {
  New-Item -ItemType Directory -Force -Path $pluginsRoot | Out-Null
}

if (Test-Path $pluginDest) {
  Remove-Item -Recurse -Force $pluginDest
}
Copy-Item -Recurse -Force $pluginSrc $pluginDest

$winHooks = @'
{
  "dqtx-agy-title": {
    "Stop": [
      {
        "type": "command",
        "command": "py -3 -X utf8 ./scripts/oil_agy_title.py hook",
        "timeout": 10
      }
    ]
  }
}
'@
[System.IO.File]::WriteAllText((Join-Path $pluginDest "hooks.json"), $winHooks + "`n", (New-Object System.Text.UTF8Encoding($false)))
Write-Host "已安装 dqtx-agy-title 到：$pluginDest" -ForegroundColor Green

if (-not $SkipDoctor) {
  $runPy = Join-Path $pluginDest "skills\dqtx-agy-title\scripts\run.py"
  Write-Host "`n正在运行 doctor 检查..." -ForegroundColor Cyan
  $ErrorActionPreference = "Continue"
  & py -3 -X utf8 $runPy doctor
  if ($LASTEXITCODE -ne 0) {
    Write-Warning "doctor 检查返回非零退出码 ($LASTEXITCODE)，请确认已安装 Python 3.9+ 与 agy CLI。"
  }
}

Write-Host "`n完成！新开一个 Antigravity 会话即可生效；也可在 Customizations -> Installed 中管理 dqtx-agy-title。"
