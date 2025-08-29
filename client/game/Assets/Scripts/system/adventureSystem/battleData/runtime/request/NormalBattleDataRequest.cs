using System.Collections.Generic;


public class NormalBattleDataRequest : ABattleDataRequest
{
    /// <summary>
    /// 角色数据
    /// </summary>
    public List<HeroProtoData> heroList;

    /// <summary>
    /// 英雄阵营主角id
    /// </summary>
    public int heroMainUnitId;

    /// <summary>
    /// pvp对方数据
    /// </summary>
    public List<HeroProtoData> monsterList;
    
    /// <summary>
    /// 机器人属性比例
    /// </summary>
    public float monsterAttrRate;

    /// <summary>
    /// 地点id
    /// </summary>
    public int placeId;
}