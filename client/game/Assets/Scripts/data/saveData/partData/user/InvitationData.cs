
using System.Collections.Generic;
using MemoryPack;
using ShineEngine;

[MemoryPackable,UnityEngine.Scripting.Preserve]
public partial class InvitationData
{
    /// <summary>
    /// 邀请码
    /// </summary>
    public string invitationCode;

    /// <summary>
    /// 过期时间
    /// </summary>
    public long expireTime;
    
    /// <summary>
    /// 用户数据
    /// </summary>
    public Dictionary<string, ShareItemInfo> infoMap = new Dictionary<string, ShareItemInfo>();

    /// <summary>
    /// 邀请码奖励
    /// </summary>
    public SafeInt invitationCodeReward = -1;
}


[MemoryPackable,UnityEngine.Scripting.Preserve]
public partial class ShareItemInfo
{
    /// <summary>
    /// 领取进度
    /// </summary>
    public SafeInt pro;
}