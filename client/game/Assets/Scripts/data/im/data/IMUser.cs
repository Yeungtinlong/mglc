using System;

/// <summary>
/// 聊天角色信息
/// </summary>
[Serializable]
public class IMUser
{
    public int uuid { get; set; }
    public string name { get; set; }
    public string avatarUrl { get; set; }
    public int level { get; set; }
    public int titleId { get; set; }
    
}