using System;

/// <summary>
/// 消息体
/// </summary>
[Serializable]
public class IMessage
{
    /// <summary>
    /// 聊天服链接唯一id
    /// </summary>
    public Guid websocketId { get; set; }
    
    /// <summary>
    /// 消息类型（本地用）
    /// </summary>
    public int type { get; set; }
    
    /// <summary>
    /// 用户信息
    /// </summary>
    public IMUser user { get; set; }
    
    /// <summary>
    /// 渠道
    /// </summary>
    public string channel { get; set; }
    
    /// <summary>
    /// 消息时间
    /// </summary>
    public long time { get; set; }
    
    /// <summary>
    /// 消息内容
    /// </summary>
    public string msg { get; set; }
    
}