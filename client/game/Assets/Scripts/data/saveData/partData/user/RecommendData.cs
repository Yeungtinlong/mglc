using System;
using System.Collections.Generic;
using MemoryPack;
using ShineEngine;

[MemoryPackable,UnityEngine.Scripting.Preserve]
public partial class RecommendData
{
    /// <summary>
    /// 已经查看过得游戏
    /// </summary>
    public List<string> gameList = new List<string>();
}