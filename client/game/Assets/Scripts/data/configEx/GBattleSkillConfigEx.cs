

using System.Collections.Generic;

public class GBattleSkillConfigEx : IConfigEx
{
    
    public static Dictionary<int, List<int>> unitIdSkillDic = new ();

    public static string[] tagArr = {"大招", "普攻", "支援", "强化", "光环", "属性"};
    
    public void onInit()
    {
        foreach (var battleSkillConfig in GBattleSkillConfig.getGDic())
        {
            unitIdSkillDic.TryGetValue(battleSkillConfig.unitId, out var skillList);
            skillList ??= new List<int>();
            skillList.Add(battleSkillConfig.id);
            unitIdSkillDic[battleSkillConfig.unitId] = skillList;
        }
    }


    /// <summary>
    /// 获取该单位的技能列表
    /// </summary>
    /// <param name="unitId"></param>
    /// <returns></returns>
    public static List<int> getSkillListByUnitId(int unitId)
    {
        unitIdSkillDic.TryGetValue(unitId, out var skillList);
        skillList?.Sort();
        return skillList;
    }


    /// <summary>
    /// 获取标签
    /// </summary>
    /// <param name="tagId"></param>
    /// <returns></returns>
    public static string getTagStr(int tagId)
    {
        if (tagId < 1 || tagId > tagArr.Length)
        {
            return "";
        }
        return tagArr[tagId - 1];
    }
}