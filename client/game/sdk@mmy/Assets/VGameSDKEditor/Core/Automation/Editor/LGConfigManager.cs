using UnityEditor.Build;
using UnityEditor.Build.Reporting;

namespace ByteDance.Union
{
    public class LGConfigManager : IPreprocessBuildWithReport
    {
        public int callbackOrder => 0;
        public async void OnPreprocessBuild(BuildReport report)
        {
#if UNITY_ANDROID
            await LGAndroidConfig.Download2();
#endif
        }
    }
}