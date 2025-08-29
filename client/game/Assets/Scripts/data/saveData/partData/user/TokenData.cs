using System.Collections.Generic;
using MemoryPack;
using ShineEngine;

/// <summary>
/// 战令
/// </summary>
[MemoryPackable,UnityEngine.Scripting.Preserve]
public partial class TokenData
{
    /// <summary>
    /// 赛季
    /// </summary>
    public int season;

    /// <summary>
    /// 战令等级
    /// </summary>
    public int level;

    /// <summary>
    /// 经验
    /// </summary>
    public int exp;

    /// <summary>
    /// 奖励数据
    /// </summary>
    public Dictionary<string, int> rewardMap;
    
    /// <summary>
    /// 过期时间
    /// </summary>
    public long expireTime;

    /// <summary>
    /// 招募令激活状态
    /// </summary>
    public int activeState;
}

public class TokenBadgeData
{
    public int freeBadgeId;

    public int payBadgeId;
}
