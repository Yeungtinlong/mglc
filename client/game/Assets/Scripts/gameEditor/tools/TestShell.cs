using System.Diagnostics;
using System.IO;
using ShineEngine;
using UnityEditor;
using UnityEngine;

public class TestShell
{
    [MenuItem("Shine/测试/运行shell")]
    public static void testShell()
    {
        ProcessStartInfo psi = new ProcessStartInfo();
        psi.FileName = "/usr/local/bin/pod";
        psi.UseShellExecute = false;
        psi.RedirectStandardOutput = true;
        psi.CreateNoWindow = true;
        psi.ErrorDialog = true;
        psi.WorkingDirectory =  Path.GetFullPath("../release/appstore/ios");
        // psi.WorkingDirectory =  Path.GetFullPath("sdk@groMore/run.sh");
        psi.Arguments = "install";

        Process p = Process.Start(psi);
        p.OutputDataReceived += (object sender, DataReceivedEventArgs e) =>
        {
            if (e.Data != null)
            {
                Ctrl.log("[Shell] " + e.Data);
            }
            else
            {
                UnityEngine.Debug.Log("完成");
            }
        };
        p.BeginOutputReadLine();
    }
}