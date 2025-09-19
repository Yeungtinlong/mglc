using System;
using ShineEngine;

public partial class BattleUIManager
{
    public SSet<string> assetSet = new SSet<string>();
    
    /// <summary>
    /// 加载资源
    /// </summary>
    /// <param name="assetName"></param>
    /// <param name="overFunc"></param>
    protected void loadVersionAsset(string assetName, Action<bool, string, object> overFunc)
    {
        AssetControl.loadVersionAsset(assetName,((success, errMsg, obj) =>
        {
            // 战斗已销毁
            if (_stateHelper == null)
            {
                AssetControl.unLoadVersionAsset(assetName);
            }
            else
            {
                if (!success)
                {
                    AssetControl.unLoadVersionAsset(assetName);
                }
                overFunc.Invoke(success, errMsg, obj);
            }
        }));
    }

    /// <summary>
    /// 释放资源
    /// </summary>
    /// <param name="assetName"></param>
    protected void unLoadVersionAsset(string assetName)
    {
        AssetControl.unLoadVersionAsset(assetName);
    }

    /// <summary>
    /// 释放资源
    /// </summary>
    public void assetDestroyBattle()
    {
        if (assetSet == null)
        {
            return;
        }
        
        foreach (var assetName in assetSet)
        {
            unLoadVersionAsset(assetName);
        }
        assetSet.clear();
    }
}