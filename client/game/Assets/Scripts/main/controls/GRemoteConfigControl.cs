using System;
using ShineEngine;
using UnityEngine.Scripting;

public class GameRecommendData
{
    public int key;
    public string name;
    public string describe;
    public string iconUrl;
    public string path;
    public string iosPath;
    /// <summary>
    /// 渠道对应跳转地址
    /// </summary>
    public SMap<string, string> channelUrlDict = new SMap<string, string>();
}

[Preserve]
public class GResponseGameConfigData : ResponseGameConfigData
{
    /// <summary>
    /// 游戏推荐
    /// </summary>
    public SList<GameRecommendData> gameRecommendDict;

    /// <summary>
    /// AB测试
    /// </summary>
    public string abTest;
}

/// <summary>
/// 远程配置文件
/// </summary>
public class GRemoteConfigControl : RemoteConfigControl
{
    public override void requestRemoteConfig(Action complateFunc, Action<string> errorFunc)
    {
        initRemoteConfig<GResponseGameConfigData>(() =>
        {
            complateFunc?.Invoke();
        }, errorFunc);
    }
}