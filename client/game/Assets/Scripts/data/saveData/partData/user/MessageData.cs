using MemoryPack;
using ShineEngine;

/// <summary>
/// 订阅消息数据
/// </summary>
[MemoryPackable,UnityEngine.Scripting.Preserve]
public partial class MessageData : BaseSaveData
{
    /// <summary>
    /// 消息id
    /// </summary>
    public int id;

    /// <summary>
    /// 开关状态
    /// </summary>
    public int state;

    /// <summary>
    /// 订阅时间
    /// </summary>
    public long time;

    /// <summary>
    /// 订阅返回值
    /// 值包括'accept'、'reject'、'ban'、'filter'。'accept'表示用户同意订阅该条id对应的模板消息，
    /// 'reject'表示用户拒绝订阅该条id对应的模板消息，'ban'表示已被后台封禁，'filter'表示该模板因为模板标题同名被后台过滤
    /// </summary>
    public string tmplSubVal;

    public bool isOpen()
    {
        return state == 1;
    }
}