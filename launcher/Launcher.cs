// ARAHelper.exe: opens ARAHelperGUI.ps1 (next to this exe) without a console window.
// The scripts stay plain text next to it, so what runs can always be read.
using System;
using System.Diagnostics;
using System.IO;
using System.Windows.Forms;

static class Launcher
{
    [STAThread]
    static void Main()
    {
        string gui = Path.Combine(AppDomain.CurrentDomain.BaseDirectory, "ARAHelperGUI.ps1");
        if (!File.Exists(gui))
        {
            MessageBox.Show("ARAHelperGUI.ps1 was not found. Keep this exe in the extracted ARA_Helper_for_Studio_Pro folder.",
                "ARA Helper for Studio Pro", MessageBoxButtons.OK, MessageBoxIcon.Error);
            return;
        }
        // Full path: never pick up a powershell.exe placed next to this exe
        string ps = Path.Combine(Environment.SystemDirectory, @"WindowsPowerShell\v1.0\powershell.exe");
        var psi = new ProcessStartInfo(ps, "-NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File \"" + gui + "\"");
        psi.UseShellExecute = false;
        psi.CreateNoWindow = true;
        Process.Start(psi);
    }
}
