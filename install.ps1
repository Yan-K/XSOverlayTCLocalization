# XSOverlay 注音鍵盤自動安裝
# 自動偵測 Steam 與 XSOverlay 安裝位置，依照 XSOverlay 版本複製對應的鍵盤配置。
#
# 用法：
#   雙擊 Install.bat
#   或：powershell -ExecutionPolicy Bypass -File install.ps1 [-Path "XSOverlay 安裝資料夾"]

param(
    [string]$Path
)

$ErrorActionPreference = 'Stop'
$AppId = '1173510'

# 每個鍵盤資料夾位置對應的配置檔，新版結構放前面
$Layouts = @(
    @{ Dir = 'SharedAssets\Plugins\KeyboardLayout';               File = 'Keyboard-Beta716.json';   Name = 'Beta Build 716 以後' },
    @{ Dir = 'XSOverlay_Data\StreamingAssets\Plugins\KeyboardLayout'; File = 'Keyboard-Stable702.json'; Name = '正式版 Build 702' }
)

function Write-Step($msg)  { Write-Host "  $msg" }
function Write-Ok($msg)    { Write-Host "  $msg" -ForegroundColor Green }
function Write-Warn2($msg) { Write-Host "  $msg" -ForegroundColor Yellow }
function Write-Err($msg)   { Write-Host "  $msg" -ForegroundColor Red }

function Get-SteamRoots {
    $roots = @()
    $keys = @(
        @{ Key = 'HKCU:\Software\Valve\Steam';             Name = 'SteamPath' },
        @{ Key = 'HKLM:\SOFTWARE\WOW6432Node\Valve\Steam'; Name = 'InstallPath' },
        @{ Key = 'HKLM:\SOFTWARE\Valve\Steam';             Name = 'InstallPath' }
    )
    foreach ($k in $keys) {
        try {
            $v = (Get-ItemProperty -Path $k.Key -Name $k.Name -ErrorAction Stop).($k.Name)
            if ($v) { $roots += ($v -replace '/', '\') }
        } catch { }
    }
    $roots += "${env:ProgramFiles(x86)}\Steam", "$env:ProgramFiles\Steam"
    $roots | Where-Object { $_ -and (Test-Path -LiteralPath $_) } |
        ForEach-Object { (Resolve-Path -LiteralPath $_).Path.TrimEnd('\') } |
        Sort-Object -Unique
}

function Get-SteamLibraries([string[]]$steamRoots) {
    $libs = @()
    foreach ($root in $steamRoots) {
        $libs += $root
        foreach ($vdf in @("$root\steamapps\libraryfolders.vdf", "$root\config\libraryfolders.vdf")) {
            if (-not (Test-Path -LiteralPath $vdf)) { continue }
            $text = Get-Content -LiteralPath $vdf -Raw -Encoding UTF8
            foreach ($m in [regex]::Matches($text, '"path"\s+"([^"]+)"')) {
                $libs += ($m.Groups[1].Value -replace '\\\\', '\')
            }
        }
    }
    $libs | Where-Object { Test-Path -LiteralPath $_ } |
        ForEach-Object { (Resolve-Path -LiteralPath $_).Path.TrimEnd('\') } |
        Sort-Object -Unique
}

function Find-XSOverlay {
    $libs = Get-SteamLibraries (Get-SteamRoots)
    foreach ($lib in $libs) {
        $acf = "$lib\steamapps\appmanifest_$AppId.acf"
        if (-not (Test-Path -LiteralPath $acf)) { continue }
        $text = Get-Content -LiteralPath $acf -Raw -Encoding UTF8
        $dir = [regex]::Match($text, '"installdir"\s+"([^"]+)"').Groups[1].Value
        if (-not $dir) { continue }
        $full = "$lib\steamapps\common\$dir"
        if (Test-Path -LiteralPath $full) {
            return [pscustomobject]@{
                Path    = $full
                BetaKey = [regex]::Match($text, '"BetaKey"\s+"([^"]*)"').Groups[1].Value
            }
        }
    }
    # 沒有 appmanifest 時，直接找預設資料夾名稱
    foreach ($lib in $libs) {
        foreach ($name in 'XSOverlay', 'XSOverlay_Beta') {
            $full = "$lib\steamapps\common\$name"
            if (Test-Path -LiteralPath $full) { return [pscustomobject]@{ Path = $full; BetaKey = '' } }
        }
    }
    return $null
}

function Find-KeyboardLayout([string]$installPath) {
    foreach ($l in $Layouts) {
        $dir = Join-Path $installPath $l.Dir
        if (Test-Path -LiteralPath (Join-Path $dir 'Keyboard.json')) {
            return [pscustomobject]@{ Dir = $dir; File = $l.File; Name = $l.Name }
        }
    }
    return $null
}

function Exit-Script([int]$code) {
    Write-Host ''
    exit $code
}

Write-Host ''
Write-Host '  XSOverlay 注音鍵盤安裝' -ForegroundColor Cyan
Write-Host ''

# 1. 找 XSOverlay
if ($Path) {
    if (-not (Test-Path -LiteralPath $Path)) { Write-Err "找不到資料夾：$Path"; Exit-Script 1 }
    $xso = [pscustomobject]@{ Path = (Resolve-Path -LiteralPath $Path).Path; BetaKey = '' }
} else {
    $xso = Find-XSOverlay
}

$layout = if ($xso) { Find-KeyboardLayout $xso.Path } else { $null }

while (-not $layout) {
    if ($xso) {
        Write-Warn2 "在 $($xso.Path) 找不到鍵盤配置資料夾。"
    } else {
        Write-Warn2 '找不到 XSOverlay 安裝位置。'
    }
    Write-Step '請貼上 XSOverlay 安裝資料夾路徑'
    Write-Step '（Steam 對 XSOverlay 按右鍵 > 管理 > 瀏覽本機檔案，複製網址列）'
    Write-Step '直接按 Enter 取消。'
    $in = (Read-Host '  路徑').Trim().Trim('"')
    if (-not $in) { Exit-Script 1 }
    if (-not (Test-Path -LiteralPath $in)) { Write-Err '資料夾不存在。'; $xso = $null; continue }
    $xso = [pscustomobject]@{ Path = (Resolve-Path -LiteralPath $in).Path; BetaKey = '' }
    $layout = Find-KeyboardLayout $xso.Path
}

$source = Join-Path $PSScriptRoot $layout.File
if (-not (Test-Path -LiteralPath $source)) {
    Write-Err "找不到 $($layout.File)，請確認 install.ps1 跟鍵盤配置檔在同一個資料夾。"
    Exit-Script 1
}

Write-Step "XSOverlay：$($xso.Path)"
Write-Step "版本：$($layout.Name)"
Write-Host ''

# 2. 確認 XSOverlay 已關閉
while ($true) {
    $running = Get-Process -ErrorAction SilentlyContinue | Where-Object { $_.Name -like 'XSOverlay*' }
    if (-not $running) { break }
    Write-Warn2 'XSOverlay 正在執行，請先完全關閉 XSOverlay。'
    $ans = Read-Host '  關閉後按 Enter 繼續，輸入 q 取消'
    if ($ans -eq 'q') { Exit-Script 1 }
}

# 3. 備份並覆蓋
$target = Join-Path $layout.Dir 'Keyboard.json'
$backup = "$target.bak"
try {
    $current = Get-Content -LiteralPath $target -Raw -Encoding UTF8
    if ($current -notmatch 'ㄅ') {
        Copy-Item -LiteralPath $target -Destination $backup -Force
        Write-Step "已備份原本的鍵盤：Keyboard.json.bak"
    }
    Copy-Item -LiteralPath $source -Destination $target -Force
} catch {
    if ($_.Exception -is [System.UnauthorizedAccessException]) {
        Write-Err '沒有寫入權限，請對 Install.bat 按右鍵 > 以系統管理員身分執行。'
    } else {
        Write-Err "安裝失敗：$($_.Exception.Message)"
    }
    Exit-Script 1
}

Write-Ok '安裝完成！重新啟動 XSOverlay 即可使用注音鍵盤。'
Exit-Script 0
