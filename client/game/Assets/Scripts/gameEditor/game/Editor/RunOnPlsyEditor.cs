using UnityEditor;
using UnityEngine;
[InitializeOnLoad]
public class RunOnPlay : ScriptableObject
{
    static RunOnPlay()
    {
        EditorApplication.playModeStateChanged += OnPlayModeStateChange;
    }
    static void OnPlayModeStateChange(PlayModeStateChange state)
    {
        if (state == PlayModeStateChange.ExitingEditMode)
        {
            // 在这里输入你要运行的代码
            Debug.Log("===》播放前重新编译脚本");
            AssetDatabase.Refresh();
        }
    }
}