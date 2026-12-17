# Makes the two release zips in dist\<version>\ :
#   ARA_Helper_for_Studio_Pro_<version>.zip       scripts only
#   ARA_Helper_for_Studio_Pro_<version>_exe.zip   the same plus ARAHelper.exe (opens the window without a console)
# Usage: powershell -ExecutionPolicy Bypass -File .\build.ps1 1.1.0
param([Parameter(Mandatory)][ValidatePattern('^\d+\.\d+\.\d+$')][string]$Version)

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing, System.IO.Compression.FileSystem
$root = $PSScriptRoot
$out  = Join-Path $root "dist\$Version"
# Never delete old output: a leftover file could slip into the zip, so stop instead
if (Test-Path -LiteralPath $out) { throw "$out already exists. Move it away (e.g. to the Recycle Bin) and run again." }

foreach ($f in 'ARAHelper.ps1', 'ARAHelperGUI.ps1') {
    if (-not (Select-String -LiteralPath (Join-Path $root $f) -SimpleMatch "Studio Pro $Version" -Quiet)) { throw "$f does not say version $Version in its header." }
}

function Copy-Release([string]$stage) {
    New-Item -ItemType Directory -Force $stage | Out-Null
    Copy-Item (Join-Path $root '*') $stage -Include 'ARAHelper.ps1', 'ARAHelperGUI.ps1', 'LICENSE', 'README*.md'
    foreach ($d in 'FadeFix', 'Macros', 'lang', 'docs') { Copy-Item (Join-Path $root $d) $stage -Recurse }
}

# Entry names with "/": ZipFile.CreateFromDirectory on .NET Framework writes "\", which some unzip tools mishandle
function New-Zip([string]$dir, [string]$zipPath) {
    $base = Split-Path $dir
    $zip = [IO.Compression.ZipFile]::Open($zipPath, 'Create')
    try {
        foreach ($f in Get-ChildItem -LiteralPath $dir -Recurse -File) {
            $name = $f.FullName.Substring($base.Length + 1).Replace('\', '/')
            [void][IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, $f.FullName, $name, 'Optimal')
        }
    } finally { $zip.Dispose() }
}

# Window icon drawn the same way as in ARAHelperGUI.ps1, saved as PNG frames inside an .ico
function New-Icon([string]$path) {
    $frames = foreach ($size in 16, 32, 256) {
        $bmp = New-Object Drawing.Bitmap $size, $size
        $g = [Drawing.Graphics]::FromImage($bmp)
        $g.SmoothingMode = 'AntiAlias'; $g.TextRenderingHint = 'AntiAliasGridFit'
        $g.FillRectangle((New-Object Drawing.SolidBrush ([Drawing.Color]::FromArgb(0, 120, 110))), 0, 0, $size, $size)
        $g.DrawString('ARA', (New-Object Drawing.Font('Segoe UI', ($size * 10 / 32), [Drawing.FontStyle]::Bold, 'Pixel')), [Drawing.Brushes]::White,
            (New-Object Drawing.RectangleF 0, 0, $size, $size), (New-Object Drawing.StringFormat -Property @{ Alignment = 'Center'; LineAlignment = 'Center' }))
        $g.Dispose()
        $ms = New-Object IO.MemoryStream; $bmp.Save($ms, [Drawing.Imaging.ImageFormat]::Png); $bmp.Dispose()
        , @($size, $ms.ToArray())
    }
    $w = New-Object IO.BinaryWriter([IO.File]::Create($path))
    try {
        $w.Write([uint16]0); $w.Write([uint16]1); $w.Write([uint16]$frames.Count)
        $offset = 6 + 16 * $frames.Count
        foreach ($f in $frames) {
            $s = $f[0] % 256  # 0 means 256
            $w.Write([byte]$s); $w.Write([byte]$s); $w.Write([byte]0); $w.Write([byte]0)
            $w.Write([uint16]1); $w.Write([uint16]32); $w.Write([uint32]$f[1].Length); $w.Write([uint32]$offset)
            $offset += $f[1].Length
        }
        foreach ($f in $frames) { $w.Write($f[1]) }
    } finally { $w.Close() }
}

# 1. Scripts only
$plain = Join-Path $out 'plain\ARA_Helper_for_Studio_Pro'
Copy-Release $plain
New-Zip $plain (Join-Path $out "ARA_Helper_for_Studio_Pro_$Version.zip")

# 2. With ARAHelper.exe
$withExe = Join-Path $out 'exe\ARA_Helper_for_Studio_Pro'
Copy-Release $withExe
$tmp = Join-Path $out 'build'
New-Item -ItemType Directory -Force $tmp | Out-Null
New-Icon (Join-Path $tmp 'ARAHelper.ico')
Set-Content -LiteralPath (Join-Path $tmp 'AssemblyInfo.cs') -Encoding UTF8 -Value @"
using System.Reflection;
[assembly: AssemblyTitle("ARA Helper for Studio Pro")]
[assembly: AssemblyProduct("ARA Helper for Studio Pro")]
[assembly: AssemblyCopyright("ChromeBread feat. BlackDream / MIT License")]
[assembly: AssemblyVersion("$Version.0")]
[assembly: AssemblyFileVersion("$Version.0")]
"@
$csc = Join-Path ([Runtime.InteropServices.RuntimeEnvironment]::GetRuntimeDirectory()) 'csc.exe'
& $csc /nologo /target:winexe /optimize+ /debug- /platform:anycpu "/win32icon:$(Join-Path $tmp 'ARAHelper.ico')" `
    "/out:$(Join-Path $withExe 'ARAHelper.exe')" (Join-Path $root 'launcher\Launcher.cs') (Join-Path $tmp 'AssemblyInfo.cs')
if ($LASTEXITCODE) { throw "csc failed ($LASTEXITCODE)" }
$fv = (Get-Item (Join-Path $withExe 'ARAHelper.exe')).VersionInfo.FileVersion
if ($fv -ne "$Version.0") { throw "ARAHelper.exe has version $fv, expected $Version.0" }
New-Zip $withExe (Join-Path $out "ARA_Helper_for_Studio_Pro_${Version}_exe.zip")

Get-ChildItem $out -Filter *.zip | ForEach-Object { '{0}  {1:N0} bytes' -f $_.Name, $_.Length }
