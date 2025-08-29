public class TalentData : BaseSaveData
{
    public int talentID;

    /// <summary>
    /// 天赋的加点等级，装备磁条等级不记录，需要时去动态获取
    /// </summary>
    public int level;

    //变异技能id,默认0
    public int skillid;

    //来自装备的技能等级加成,不存
    public int addLevel;
}