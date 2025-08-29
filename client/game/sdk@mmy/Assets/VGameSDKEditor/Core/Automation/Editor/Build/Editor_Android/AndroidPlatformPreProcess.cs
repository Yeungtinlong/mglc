using UnityEditor.Build.Reporting;

#if UNITY_EDITOR

namespace ByteDance.Union
{
    /// <summary>
    /// Android平台 打包前预处理.
    /// </summary>
    internal static class AndroidPlatformPreProcess
    {
        public static void OnPreprocessBuild(BuildReport report)
        {
            // 没有账号模块.
            if (!VPackageManager.HasComponent(LGComponenetType.Account))
            {
                VGameParamsManager.FieldValueChange("Android_Login_Mode", VGameParams.LoginMode.NO_LOGIN);
            }
        }
    }
}
#endif