using UnityEditor;

namespace ByteDance.Union
{
    [InitializeOnLoad]
    public class VGameSdkInitializeOnLoad
    {
        static VGameSdkInitializeOnLoad()
        {
            // 更新构建脚本.
            BuildScriptManager.UpdateBuildScriptContent();
        }
    }
}