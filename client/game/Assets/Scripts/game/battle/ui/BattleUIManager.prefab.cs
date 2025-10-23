using System;
using System.Collections.Generic;
using ShineEngine;
using UnityEngine;

public partial class BattleUIManager
{
    public static Dictionary<string, GameObject> prefabObjDict = new Dictionary<string, GameObject>();

    /// <summary>
    /// 加载预制体对象
    /// </summary>
    /// <param name="prefabUrl"></param>
    /// <param name="overCb"></param>
    public void loadPrefab(string prefabUrl, Action<GameObject> overCb)
    {
        if (prefabObjDict.ContainsKey(prefabUrl))
        {
            overCb?.Invoke(prefabObjDict[prefabUrl]);
        }
        else
        {
            loadVersionAsset(prefabUrl, (b, s, arg3) =>
            {
                if (!b || arg3 == null)
                {
                    Ctrl.log("战斗资源加载失败", prefabUrl);
                    return;
                }
                
                if (!prefabObjDict.ContainsKey(prefabUrl))
                {
                    prefabObjDict.Add(prefabUrl, arg3 as GameObject);
                }
                overCb?.Invoke(prefabObjDict[prefabUrl]);
            });
        }
    }
    
    /// <summary>
    /// 释放资源
    /// </summary>
    public void prefabDestroyBattle()
    {
        if (prefabObjDict == null)
        {
            return;
        }
        
        prefabObjDict.Clear();
    }
}