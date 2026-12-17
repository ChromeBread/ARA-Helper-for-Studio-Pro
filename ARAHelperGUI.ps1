<#
.SYNOPSIS
  ARA Helper for Studio Pro 1.1.0（2026年12月17日）
  ARAHelper.ps1 の GUI 版。右クリック →「PowerShell で実行」で開く。
  処理は ARAHelper.ps1 を呼び出して行う（同じフォルダに置くこと）。
#>
param(
    [string]$Path,
    [switch]$StartMenu,
    [switch]$InstallFadeFix,
    [string]$Language
)

Add-Type -AssemblyName System.Windows.Forms, System.Drawing
[Windows.Forms.Application]::EnableVisualStyles()

$AppName      = 'ARA Helper for Studio Pro'
$Cli          = Join-Path $PSScriptRoot 'ARAHelper.ps1'
$ExeName      = 'Studio Pro.exe'
$ShortcutName = 'Studio Pro (ARA Helper).lnk'
# Same search list as ARAHelper.ps1
$Candidates   = @(
    "$env:ProgramFiles\Fender\Studio Pro 8\$ExeName",
    "$env:ProgramFiles\Fender\Studio Pro\$ExeName"
)
$SettingsDir  = Join-Path $env:APPDATA 'CBApps\ARA Helper for Studio Pro'
$Languages    = [ordered]@{ 'en' = 'English'; 'ja' = '日本語'; 'ko' = '한국어'; 'id' = 'Bahasa Indonesia'; 'fr' = 'Français'; 'zh-TW' = '繁體中文' }

# Same as in ARAHelper.ps1
function Get-DefaultLanguage {
    $f = Join-Path $SettingsDir 'language.txt'
    if (Test-Path -LiteralPath $f) {
        $l = "$(Get-Content -LiteralPath $f -TotalCount 1)".Trim()
        if ($Languages.Contains($l)) { return $l }
    }
    $c = (Get-UICulture).Name
    if ($c -match '^zh-(TW|HK|MO|Hant)') { return 'zh-TW' }
    if ($Languages.Contains($c.Split('-')[0])) { return $c.Split('-')[0] }
    'en'
}

# English first, so a key missing in another language shows in English
function Get-Strings([string]$lang) {
    $dir = Join-Path $PSScriptRoot 'lang'
    $s = Import-PowerShellDataFile (Join-Path $dir 'en.psd1')
    if ($lang -ne 'en') { (Import-PowerShellDataFile (Join-Path $dir "$lang.psd1")).GetEnumerator() | ForEach-Object { $s[$_.Key] = $_.Value } }
    $s
}

if (-not $Languages.Contains("$Language")) { $Language = Get-DefaultLanguage }
$Str = Get-Strings $Language

function Test-Admin {
    ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole(
        [Security.Principal.WindowsBuiltInRole]::Administrator)
}

function Test-Writable([string]$dir) {
    $probe = Join-Path $dir ('.write_test_' + [guid]::NewGuid().ToString('N'))
    try { [IO.File]::WriteAllText($probe, ''); Remove-Item -LiteralPath $probe; return $true }
    catch { return $false }
}

function Get-ExePath {
    $p = $txtPath.Text.Trim().Trim('"')
    if (Test-Path -LiteralPath $p -PathType Container) { $p = Join-Path $p $ExeName }
    if ($p -and (Test-Path -LiteralPath $p -PathType Leaf)) { return $p }
    [Windows.Forms.MessageBox]::Show($form, ($Str.ExeNotFound -f $ExeName), $AppName, 'OK', 'Warning') | Out-Null
    return $null
}

# Returns $false when the GUI was reopened as administrator (caller must stop)
function Confirm-Writable([string]$exe) {
    $dir = Split-Path $exe
    if (Test-Writable $dir) { return $true }
    if (Test-Admin) { return $true }  # let the CLI report the real error
    $r = [Windows.Forms.MessageBox]::Show($form, ($Str.NeedAdminGui -f $dir), $AppName, 'YesNo', 'Question', 'Button1')
    if ($r -ne 'Yes') { return $false }
    # powershell.exe hides its own console; Start-Process -WindowStyle Hidden would hide the form too
    $argList = @('-NoProfile', '-WindowStyle', 'Hidden', '-ExecutionPolicy', 'Bypass', '-File', "`"$PSCommandPath`"", '-Path', "`"$exe`"", '-Language', $Language)
    if ($chkStartMenu.Checked) { $argList += '-StartMenu' }
    if ($chkFadeFix.Checked)   { $argList += '-InstallFadeFix' }
    try { Start-Process powershell.exe -Verb RunAs -ArgumentList $argList; $form.Close() }
    catch { [Windows.Forms.MessageBox]::Show($form, $Str.ElevationCancelled, $AppName) | Out-Null }
    return $false
}

function Invoke-Cli([hashtable]$cliArgs) {
    $cliArgs.Language = $Language
    $form.Cursor = 'WaitCursor'
    try {
        # shortcut: runs on the UI thread; the CLI finishes in about a second, move to a runspace if it grows
        $out = & $Cli @cliArgs *>&1 | Out-String -Width 4096
        $ok = ($LASTEXITCODE -eq 0)
    } catch {
        $out = $Str.Error -f $_.Exception.Message; $ok = $false
    } finally { $form.Cursor = 'Default' }
    $txtLog.AppendText($out.Trim() + "`r`n`r`n")
    Update-State
    return $ok
}

function Update-State {
    $lnk = Join-Path ([Environment]::GetFolderPath('Desktop')) $ShortcutName
    $btnLaunch.Enabled = Test-Path -LiteralPath $lnk
}

# ---- layout ------------------------------------------------------------------------------

$form = New-Object Windows.Forms.Form -Property @{
    ClientSize = '560,570'; MinimumSize = '576,554'; StartPosition = 'CenterScreen'
}

# Our own icon, drawn in code (no image taken from other software)
$iconBmp = New-Object Drawing.Bitmap 32, 32
$g = [Drawing.Graphics]::FromImage($iconBmp)
$g.SmoothingMode = 'AntiAlias'; $g.TextRenderingHint = 'AntiAliasGridFit'
$g.FillRectangle((New-Object Drawing.SolidBrush ([Drawing.Color]::FromArgb(0, 120, 110))), 0, 0, 32, 32)
$g.DrawString('ARA', (New-Object Drawing.Font('Segoe UI', 10, [Drawing.FontStyle]::Bold, 'Pixel')), [Drawing.Brushes]::White,
    (New-Object Drawing.RectangleF 0, 0, 32, 32), (New-Object Drawing.StringFormat -Property @{ Alignment = 'Center'; LineAlignment = 'Center' }))
$g.Dispose()
$form.Icon = [Drawing.Icon]::FromHandle($iconBmp.GetHicon())

# "Language" stays in English so anyone can find it
$lblLang = New-Object Windows.Forms.Label -Property @{ Text = 'Language'; AutoSize = $true; Anchor = 'Top,Right' }
$cmbLang = New-Object Windows.Forms.ComboBox -Property @{ DropDownStyle = 'DropDownList'; Location = '408,10'; Size = '140,23'; Anchor = 'Top,Right'; AccessibleName = 'Language' }
$cmbLang.Items.AddRange(@($Languages.Values))
$cmbLang.SelectedIndex = @($Languages.Keys).IndexOf($Language)

# Laid out top to bottom in the order a first-time user goes through it
$grpPath = New-Object Windows.Forms.GroupBox -Property @{ Location = '12,42'; Size = '536,60'; Anchor = 'Top,Left,Right' }
$txtPath = New-Object Windows.Forms.TextBox -Property @{ Location = '10,24'; Size = '420,23'; Anchor = 'Top,Left,Right' }
$btnBrowse = New-Object Windows.Forms.Button -Property @{ Location = '438,22'; Size = '88,27'; Anchor = 'Top,Right' }
$grpPath.Controls.AddRange(@($txtPath, $btnBrowse))

$grpCreate = New-Object Windows.Forms.GroupBox -Property @{ Location = '12,110'; Size = '536,138'; Anchor = 'Top,Left,Right' }
$lblCreate = New-Object Windows.Forms.Label -Property @{ Location = '10,22'; AutoSize = $true; MaximumSize = '516,0' }
$chkStartMenu = New-Object Windows.Forms.CheckBox -Property @{ Location = '10,46'; AutoSize = $true; Checked = $StartMenu.IsPresent }
$chkFadeFix = New-Object Windows.Forms.CheckBox -Property @{ Location = '10,70'; AutoSize = $true; Checked = $InstallFadeFix.IsPresent }
# First button a new user presses: filled with the accent color (same as the window icon)
$btnCreate = New-Object Windows.Forms.Button -Property @{
    Location = '10,98'; MinimumSize = '110,30'; AutoSize = $true; AutoSizeMode = 'GrowAndShrink'; FlatStyle = 'Flat'
    BackColor = [Drawing.Color]::FromArgb(0, 120, 110); ForeColor = [Drawing.Color]::White
}
$btnCreate.FlatAppearance.BorderSize = 0
$lblCreateNote = New-Object Windows.Forms.Label -Property @{ Location = '130,105'; AutoSize = $true }
$grpCreate.Controls.AddRange(@($lblCreate, $chkStartMenu, $chkFadeFix, $btnCreate, $lblCreateNote))

$grpLaunch = New-Object Windows.Forms.GroupBox -Property @{ Location = '12,256'; Size = '536,62'; Anchor = 'Top,Left,Right' }
$btnLaunch = New-Object Windows.Forms.Button -Property @{ Location = '10,22'; MinimumSize = '110,30'; AutoSize = $true; AutoSizeMode = 'GrowAndShrink'; Enabled = $false }
$lblLaunch = New-Object Windows.Forms.Label -Property @{ Location = '130,29'; AutoSize = $true }
$grpLaunch.Controls.AddRange(@($btnLaunch, $lblLaunch))

$grpMore = New-Object Windows.Forms.GroupBox -Property @{ Location = '12,326'; Size = '536,62'; Anchor = 'Top,Left,Right' }
$btnMacro = New-Object Windows.Forms.Button -Property @{ Location = '10,22'; MinimumSize = '228,30'; AutoSize = $true; AutoSizeMode = 'GrowAndShrink' }
# Destructive action kept apart from the usual buttons
$btnUninstall = New-Object Windows.Forms.Button -Property @{ Location = '396,22'; MinimumSize = '130,30'; AutoSize = $true; AutoSizeMode = 'GrowAndShrink'; Anchor = 'Top,Right' }
$grpMore.Controls.AddRange(@($btnMacro, $btnUninstall))

$lblLog = New-Object Windows.Forms.Label -Property @{ Location = '12,396'; AutoSize = $true }
$txtLog = New-Object Windows.Forms.TextBox -Property @{
    Location = '12,416'; Size = '536,142'; Anchor = 'Top,Bottom,Left,Right'
    Multiline = $true; ReadOnly = $true; ScrollBars = 'Vertical'
}

$form.Controls.AddRange(@($lblLang, $cmbLang, $grpPath, $grpCreate, $grpLaunch, $grpMore, $lblLog, $txtLog))
$form.AcceptButton = $btnCreate
$form.ActiveControl = $btnCreate  # don't open with the path text selected

# Sets every text in the current language; the values the user chose stay as they are
function Set-UiText {
    $form.Font = New-Object Drawing.Font($Str.FontName, 9)
    $form.Text = $AppName + $(if (Test-Admin) { $Str.TitleAdmin } else { '' })
    $grpPath.Text = $Str.GrpPath
    $txtPath.AccessibleName = $Str.PathName
    $btnBrowse.Text = $Str.Browse
    $grpCreate.Text = $Str.GrpCreate
    $lblCreate.Text = $Str.CreateDesc
    $chkStartMenu.Text = $Str.StartMenu
    $chkFadeFix.Text = $Str.FadeFix
    $btnCreate.Text = $Str.Create
    $grpLaunch.Text = $Str.GrpLaunch
    $btnLaunch.Text = $Str.Launch
    $lblLaunch.Text = $Str.LaunchNote
    $grpMore.Text = $Str.GrpMore
    $btnMacro.Text = $Str.Macro
    $btnUninstall.Text = $Str.Uninstall
    $lblLog.Text = $Str.Log
    $txtLog.AccessibleName = $Str.Log
    $lblCreateNote.Text = $Str.CreateNote
    # Buttons grow with long translations: keep the labels beside them and Uninstall at the right edge
    $lblCreateNote.Left = $btnCreate.Right + 10
    $lblLaunch.Left = $btnLaunch.Right + 10
    $btnUninstall.Left = $grpMore.ClientSize.Width - $btnUninstall.Width - 10
    $lblLang.Location = New-Object Drawing.Point(($cmbLang.Left - $lblLang.Width - 6), ($cmbLang.Top + 4))
}

# ---- events ------------------------------------------------------------------------------

$cmbLang.Add_SelectedIndexChanged({
    $script:Language = @($Languages.Keys)[$cmbLang.SelectedIndex]
    $script:Str = Get-Strings $Language
    Set-UiText
    try {
        New-Item -ItemType Directory -Force $SettingsDir | Out-Null
        [IO.File]::WriteAllText((Join-Path $SettingsDir 'language.txt'), $Language)
    } catch { }  # not saved: next time it opens in the Windows display language again
})

$btnBrowse.Add_Click({
    $dlg = New-Object Windows.Forms.OpenFileDialog -Property @{ Filter = "Studio Pro|$ExeName|exe|*.exe"; Title = ($Str.BrowseTitle -f $ExeName) }
    if ($txtPath.Text -and (Test-Path -LiteralPath (Split-Path $txtPath.Text) -ErrorAction SilentlyContinue)) { $dlg.InitialDirectory = Split-Path $txtPath.Text }
    if ($dlg.ShowDialog($form) -eq 'OK') { $txtPath.Text = $dlg.FileName }
})

$btnCreate.Add_Click({
    $exe = Get-ExePath; if (-not $exe) { return }
    if (-not (Confirm-Writable $exe)) { return }
    $a = @{ Path = $exe; NoLaunch = $true }
    if ($chkStartMenu.Checked) { $a.StartMenu = $true }
    if ($chkFadeFix.Checked)   { $a.InstallFadeFix = $true }
    Invoke-Cli $a | Out-Null
})

$btnLaunch.Add_Click({
    # explorer.exe starts it as the normal user even when this GUI runs elevated
    Start-Process explorer.exe -ArgumentList "`"$(Join-Path ([Environment]::GetFolderPath('Desktop')) $ShortcutName)`""
})

$btnMacro.Add_Click({
    $dlg = New-Object Windows.Forms.OpenFileDialog -Property @{ Filter = "$($Str.SongFilter)|*.song"; Title = $Str.SongTitle }
    $songs = Join-Path ([Environment]::GetFolderPath('MyDocuments')) 'Studio Pro\Songs'
    if (Test-Path -LiteralPath $songs) { $dlg.InitialDirectory = $songs }
    if ($dlg.ShowDialog($form) -ne 'OK') { return }
    if (Invoke-Cli @{ MacroFromSong = $dlg.FileName }) {
        Start-Process explorer.exe -ArgumentList "`"$(Join-Path $PSScriptRoot 'Macros')`""
    }
})

$btnUninstall.Add_Click({
    $exe = Get-ExePath; if (-not $exe) { return }
    $r = [Windows.Forms.MessageBox]::Show($form, $Str.UninstallConfirm, $Str.UninstallTitle, 'YesNo', 'Question', 'Button2')
    if ($r -ne 'Yes') { return }
    if (-not (Confirm-Writable $exe)) { return }
    Invoke-Cli @{ Path = $exe; Uninstall = $true } | Out-Null
})

# ---- start -------------------------------------------------------------------------------

if (-not (Test-Path -LiteralPath $Cli)) {
    [Windows.Forms.MessageBox]::Show(($Str.CliMissing -f $Cli), $AppName, 'OK', 'Error') | Out-Null
    exit 1
}
Set-UiText
$txtPath.Text = if ($Path) { $Path } else { $Candidates | Where-Object { Test-Path -LiteralPath $_ } | Select-Object -First 1 }
Update-State
[void]$form.ShowDialog()
