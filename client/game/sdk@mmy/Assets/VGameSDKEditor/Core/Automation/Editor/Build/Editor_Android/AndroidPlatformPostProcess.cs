using UnityEditor;
using UnityEditor.Callbacks;

#if UNITY_EDITOR
namespace ByteDance.Union
{
    internal static class AndroidPlatformPostProcess
    {
        [PostProcessBuild(999)]
        public static void OnPostProcessBuild(BuildTarget target, string pathToBuiltProject)
        {
            
        }
    }
}
#endif