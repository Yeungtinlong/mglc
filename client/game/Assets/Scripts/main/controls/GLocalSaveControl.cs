using System;
using System.IO;
using ShineEngine;
using UnityEngine;

/// <summary>
/// 本地存储控制
/// </summary>
public class GLocalSaveControl : LocalSaveControl
{
    public override void init()
    {
        if (localSave == null)
        {
#if !UNITY_EDITOR && DY_MINI_GAME
            Debug.LogWarning("[初始化] 本地存储 DY");
            localSave = new DyLocalSave();
#else
            Debug.LogWarning("[初始化] 本地存储 Unity");
            localSave = new PlayerPrefsLocalSave();
#endif
        }
    }
}