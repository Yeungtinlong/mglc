using UnityEditor.Build;
using UnityEditor.Build.Reporting;
using UnityEngine;

namespace ByteDance.Union
{
    public class BuildListener : IPreprocessBuildWithReport
    {
        public int callbackOrder { get; }

        /// <summary>
        /// 打包前监听.
        /// </summary>
        /// <param name="report"></param>
        public void OnPreprocessBuild(BuildReport report)
        {
#if UNITY_ANDROID
            AndroidPlatformPreProcess.OnPreprocessBuild(report);
#endif
        }
    }
}