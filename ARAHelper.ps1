<#
.SYNOPSIS
  ARA Helper for Studio Pro 1.1.0（2026年12月17日）
  Fender Studio Pro 8 を「Studio One.exe」という名前で起動できるようにする（ARA プラグイン対策）。

.DESCRIPTION
  Studio Pro のフォルダに「Studio One.exe」というハードリンクを作り、
  デスクトップに「Studio Pro (ARA Helper).lnk」を作る。ハードリンクなので実体は1つで、容量は増えない。
  -InstallFadeFix で、Melodyne のフェード対策スクリプト（FadeFix フォルダ）も入れる。

  使い方（このファイルを右クリック →「PowerShell で実行」でも可。管理者が必要なら自動で確認が出る）:
    .\ARAHelper.ps1                          自動検出して作成
    .\ARAHelper.ps1 -Path "D:\Apps\Studio Pro 8"   フォルダか exe を指定
    .\ARAHelper.ps1 -StartMenu               スタートメニューにも作る
    .\ARAHelper.ps1 -InstallFadeFix          フェード対策スクリプトも入れる
    .\ARAHelper.ps1 -Uninstall               作ったものをすべてごみ箱へ移す
    .\ARAHelper.ps1 -Language en             メッセージの言語（en / ja / ko / id / fr / zh-TW）

  手動で管理者として実行する場合:
    PowerShell を「管理者として実行」で開き、
    powershell -ExecutionPolicy Bypass -File ".\ARAHelper.ps1"

  注意: Studio Pro を更新したら、もう一度実行すること（ハードリンクは更新前の exe を指したままになるため）。
#>
[CmdletBinding()]
param(
    [string]$Path,
    [switch]$StartMenu,
    [switch]$InstallFadeFix,
    [switch]$Uninstall,
    [switch]$NoLaunch,
    [string]$MacroFromSong,  # make "Volume after FX" macros for the Event FX used in this song
    [string]$Language,  # en / ja / ko / id / fr / zh-TW; default: saved choice, then the Windows display language
    [switch]$Elevated  # internal: set when relaunched as administrator
)

$ErrorActionPreference = 'Stop'
$ExeName      = 'Studio Pro.exe'
$LinkName     = 'Studio One.exe'
$ShortcutName = 'Studio Pro (ARA Helper).lnk'
$OldShortcutNames = @('Studio One (ARA用).lnk')  # names used before 1.0.0; removed by -Uninstall
$PackageName  = 'cbapps.volumeafterfx.package'
$Candidates   = @(
    "$env:ProgramFiles\Fender\Studio Pro 8\$ExeName",
    "$env:ProgramFiles\Fender\Studio Pro\$ExeName"
)
$SettingsDir  = Join-Path $env:APPDATA 'CBApps\ARA Helper for Studio Pro'
$Languages    = @('en', 'ja', 'ko', 'id', 'fr', 'zh-TW')

# Same as in ARAHelperGUI.ps1
function Get-DefaultLanguage {
    $f = Join-Path $SettingsDir 'language.txt'
    if (Test-Path -LiteralPath $f) {
        $l = "$(Get-Content -LiteralPath $f -TotalCount 1)".Trim()
        if ($Languages -contains $l) { return $l }
    }
    $c = (Get-UICulture).Name
    if ($c -match '^zh-(TW|HK|MO|Hant)') { return 'zh-TW' }
    if ($Languages -contains $c.Split('-')[0]) { return $c.Split('-')[0] }
    'en'
}

# English first, so a key missing in another language shows in English
function Get-Strings([string]$lang) {
    $dir = Join-Path $PSScriptRoot 'lang'
    $s = Import-PowerShellDataFile (Join-Path $dir 'en.psd1')
    if ($lang -ne 'en') { (Import-PowerShellDataFile (Join-Path $dir "$lang.psd1")).GetEnumerator() | ForEach-Object { $s[$_.Key] = $_.Value } }
    $s
}

if ($Languages -notcontains $Language) { $Language = Get-DefaultLanguage }
$Str = Get-Strings $Language

function Exit-Script([int]$code) {
    if ($Elevated) { Read-Host $Str.PressEnter | Out-Null }
    exit $code
}

function Fail([string]$msg) {
    Write-Host ($Str.Error -f $msg) -ForegroundColor Red
    Exit-Script 1
}

function Resolve-StudioPro {
    if ($Path) {
        $p = $Path.Trim('"')
        if (Test-Path -LiteralPath $p -PathType Container) { $p = Join-Path $p $ExeName }
        if (Test-Path -LiteralPath $p -PathType Leaf) { return (Resolve-Path -LiteralPath $p).Path }
        Fail ($Str.PathNotFound -f $p, $ExeName)
    }
    foreach ($c in $Candidates) { if (Test-Path -LiteralPath $c -PathType Leaf) { return $c } }
    Write-Host $Str.AutoNotFound -ForegroundColor Yellow
    $Candidates | ForEach-Object { Write-Host "  $_" }
    while ($true) {
        $p = (Read-Host ($Str.AskFolder -f $ExeName)).Trim('"')
        if (-not $p) { Exit-Script 1 }
        if (Test-Path -LiteralPath $p -PathType Container) { $p = Join-Path $p $ExeName }
        if (Test-Path -LiteralPath $p -PathType Leaf) { return (Resolve-Path -LiteralPath $p).Path }
        Write-Host ($Str.NoExeThere -f $ExeName) -ForegroundColor Yellow
    }
}

function Test-Admin {
    ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole(
        [Security.Principal.WindowsBuiltInRole]::Administrator)
}

function Test-Writable([string]$dir) {
    $probe = Join-Path $dir ('.write_test_' + [guid]::NewGuid().ToString('N'))
    try { [IO.File]::WriteAllText($probe, ''); Remove-Item -LiteralPath $probe; return $true }
    catch [UnauthorizedAccessException] { return $false }
}

function Restart-AsAdmin([string]$exe) {
    if ($Elevated) { Fail ($Str.ElevatedFail -f (Split-Path $exe)) }
    Write-Host ($Str.NeedAdminCli -f (Split-Path $exe))
    $argList = @('-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', "`"$PSCommandPath`"", '-Path', "`"$exe`"", '-Language', $Language, '-Elevated')
    foreach ($s in 'StartMenu', 'InstallFadeFix', 'Uninstall', 'NoLaunch') {
        if ((Get-Variable $s -ValueOnly).IsPresent) { $argList += "-$s" }
    }
    try { Start-Process powershell.exe -Verb RunAs -ArgumentList $argList }
    catch { Fail $Str.ElevationCancelled }
    exit 0
}

function Move-ToRecycleBin([string]$file) {
    Add-Type -AssemblyName Microsoft.VisualBasic
    [Microsoft.VisualBasic.FileIO.FileSystem]::DeleteFile($file, 'OnlyErrorDialogs', 'SendToRecycleBin')
}

# True when $link is a hard link of the current $exe (so it is up to date)
function Test-SameFile([string]$exe, [string]$link) {
    if (-not (Test-Path -LiteralPath $link)) { return $false }
    $names = & fsutil hardlink list $exe 2>$null
    return [bool]($names | Where-Object { $_ -ieq $link.Substring(2) })
}

function Assert-NotRunning([string[]]$paths) {
    $running = Get-Process -Name 'Studio One', 'Studio Pro' -ErrorAction SilentlyContinue |
        Where-Object { $paths -contains $_.Path }
    if ($running) { Fail $Str.StillRunning }
}

function New-Shortcut([string]$lnkPath, [string]$target) {
    $sh = New-Object -ComObject WScript.Shell
    $lnk = $sh.CreateShortcut($lnkPath)
    $lnk.TargetPath = $target
    $lnk.WorkingDirectory = Split-Path $target
    $lnk.IconLocation = "$target,0"
    $lnk.Description = $Str.ShortcutDesc
    $lnk.Save()
}

# Event FX (name, class ID) saved in a song. The song is only read, never changed.
function Get-SongEventFx([string]$song) {
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $zip = [IO.Compression.ZipFile]::OpenRead($song)
    try {
        $entry = $zip.GetEntry('Song/mediapool.xml')
        if (-not $entry) { return @() }
        $r = New-Object IO.StreamReader($entry.Open())
        try { $text = $r.ReadToEnd() } finally { $r.Close() }
    } finally { $zip.Dispose() }
    # Regex, not [xml]: the file uses an undeclared "x:" prefix, which XmlDocument rejects
    $seen = @{}
    foreach ($m in [regex]::Matches($text, '<Attributes\s[^>]*x:id="classInfo"[^>]*>') | Select-Object -First 200) {
        $tag = $m.Value
        $cid = [regex]::Match($tag, '\sclassID="(\{[0-9A-Fa-f-]{36}\})"').Groups[1].Value
        $name = [Net.WebUtility]::HtmlDecode([regex]::Match($tag, '\sname="([^"]+)"').Groups[1].Value)
        if ($cid -and $name -and -not $seen.ContainsKey($cid)) {
            $seen[$cid] = $true
            [pscustomobject]@{ Name = $name; ClassID = $cid }
        }
    }
}

function New-VolumeAfterFxMacro([string]$name, [string]$cid, [string]$outDir) {
    $file = ($name -replace '[\\/:*?"<>|]', '_') + ' (Volume after FX).studioonemacro'
    $path = Join-Path $outDir $file
    $n = [Security.SecurityElement]::Escape($name)
    $xml = @"
<?xml version="1.0" encoding="UTF-8"?>
<Macro title="$n (Volume after FX)" group="Event FX" description="Insert $n as Event FX with Process Volume after Event Effects ON">
	<CommandElement category="Audio" name="Insert Event FX (Volume after FX)">
		<CommandArgument name="cid" value="$cid"/>
		<CommandArgument name="tail" value="0"/>
	</CommandElement>
</Macro>
"@
    if (Test-Path -LiteralPath $path) { Write-Host ($Str.MacroExists -f $path); return }
    [IO.File]::WriteAllText($path, $xml, (New-Object Text.UTF8Encoding($false)))
    Write-Host ($Str.MacroMade -f $path)
}

# ---- main ----------------------------------------------------------------------------------

if ($MacroFromSong) {
    $song = $MacroFromSong.Trim('"')
    if (-not (Test-Path -LiteralPath $song -PathType Leaf)) { Fail ($Str.SongNotFound -f $song) }
    try { $fx = @(Get-SongEventFx $song) }
    catch { Fail ($Str.SongUnreadable -f $_.Exception.Message) }
    if (-not $fx.Count) { Fail $Str.NoEventFx }
    $outDir = Join-Path $PSScriptRoot 'Macros'
    New-Item -ItemType Directory -Force $outDir | Out-Null
    foreach ($f in $fx) { New-VolumeAfterFxMacro $f.Name $f.ClassID $outDir }
    Write-Host $Str.MacroHowTo -ForegroundColor Green
    Exit-Script 0
}

$exe  = Resolve-StudioPro
$dir  = Split-Path $exe
$link = Join-Path $dir $LinkName
$pkg  = Join-Path $dir "Scripts\$PackageName"
$shortcuts = @(
    (Join-Path ([Environment]::GetFolderPath('Desktop')) $ShortcutName),
    (Join-Path ([Environment]::GetFolderPath('Programs')) $ShortcutName)
)

if (-not (Test-Writable $dir)) { Restart-AsAdmin $exe }
Assert-NotRunning @($link)  # Studio Pro.exe itself may keep running; only the link gets replaced

if ($Uninstall) {
    $old = foreach ($n in $OldShortcutNames) { foreach ($s in $shortcuts) { Join-Path (Split-Path $s) $n } }
    foreach ($f in @($link, $pkg) + $shortcuts + $old) {
        if (Test-Path -LiteralPath $f) {
            try { Move-ToRecycleBin $f; Write-Host ($Str.Recycled -f $f) }
            catch { Write-Host ($Str.RecycleFailed -f $f, $_.Exception.Message) -ForegroundColor Yellow }
        }
    }
    if (Test-Path -LiteralPath $SettingsDir) {
        try {
            Add-Type -AssemblyName Microsoft.VisualBasic
            [Microsoft.VisualBasic.FileIO.FileSystem]::DeleteDirectory($SettingsDir, 'OnlyErrorDialogs', 'SendToRecycleBin')
            Write-Host ($Str.Recycled -f $SettingsDir)
        } catch { Write-Host ($Str.RecycleFailed -f $SettingsDir, $_.Exception.Message) -ForegroundColor Yellow }
    }
    Write-Host $Str.UninstallDone -ForegroundColor Green
    Write-Host $Str.UninstallMacros
    Exit-Script 0
}

# 1. Hard link
if (Test-SameFile $exe $link) {
    Write-Host ($Str.LinkUpToDate -f $link)
} else {
    if (Test-Path -LiteralPath $link) {
        # Stale link (Studio Pro was updated) or an unrelated file: keep it recoverable
        try { Move-ToRecycleBin $link; Write-Host ($Str.OldLinkRecycled -f $LinkName) }
        catch { Fail ($Str.OldLinkFailed -f $LinkName, $_.Exception.Message) }
    }
    try {
        New-Item -ItemType HardLink -Path $link -Value $exe | Out-Null
        Write-Host ($Str.LinkMade -f $link)
    } catch [UnauthorizedAccessException] {
        Fail ($Str.NoWriteRight -f $dir)
    } catch {
        $fs = (Get-Volume -DriveLetter $dir[0] -ErrorAction SilentlyContinue).FileSystem
        if ($fs -and $fs -ne 'NTFS') { Fail ($Str.NotNtfs -f $fs) }
        Fail ($Str.LinkFailed -f $_.Exception.Message)
    }
}

# 2-3. Shortcuts
try {
    New-Shortcut $shortcuts[0] $link
    Write-Host ($Str.DesktopShortcut -f $shortcuts[0])
    if ($StartMenu) {
        New-Shortcut $shortcuts[1] $link
        Write-Host ($Str.StartMenuShortcut -f $shortcuts[1])
    }
} catch {
    Fail ($Str.ShortcutFailed -f $_.Exception.Message)
}

# Optional: Melodyne fade fix script package (zip of the FadeFix folder)
if ($InstallFadeFix) {
    $src = Join-Path $PSScriptRoot 'FadeFix'
    if (-not (Test-Path -LiteralPath (Join-Path $src 'classfactory.xml'))) { Fail ($Str.FadeFixMissing -f $src) }
    $tmp = Join-Path $env:TEMP $PackageName
    try {
        Add-Type -AssemblyName System.IO.Compression.FileSystem
        if (Test-Path -LiteralPath $tmp) { Remove-Item -LiteralPath $tmp }
        [IO.Compression.ZipFile]::CreateFromDirectory($src, $tmp)
        Copy-Item -LiteralPath $tmp -Destination $pkg -Force
        Remove-Item -LiteralPath $tmp
        Write-Host ($Str.FadeFixInstalled -f $pkg)
    } catch {
        Fail ($Str.FadeFixFailed -f $_.Exception.Message)
    }
}

Write-Host ''
Write-Host $Str.Done -ForegroundColor Green
if (-not $NoLaunch -and (Read-Host $Str.AskLaunch) -match '^[yY]') {
    # explorer.exe starts it as the normal user even when this script runs elevated
    Start-Process explorer.exe -ArgumentList "`"$($shortcuts[0])`""
}
Exit-Script 0
