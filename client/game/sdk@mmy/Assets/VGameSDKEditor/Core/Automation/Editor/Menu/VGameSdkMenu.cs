using UnityEditor;
using System.Threading.Tasks;

namespace ByteDance.Union
{
    public static class VGameSdkMenu
    {
        [MenuItem(VMenuName.Open_Params_Inspector)]
        private static async Task OpenParamsInspectorScene()
        {
#if UNITY_ANDROID
            await LGAndroidConfig.Download();
#endif
            Selection.activeObject = VGameParams.Instance;
        }
    }
}