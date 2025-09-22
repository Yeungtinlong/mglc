

using System.Collections.Generic;

public class GBattleSkillConfigEx : IConfigEx
{
    // 技能等级分组
    public static Dictionary<int, List<GBattleSkillConfig>> skillLevelGroup = new ();
    
    public void onInit()
    {
        GBattleSkillConfig.getGDic().getSortedKeyList().forEach(skillLevelId =>
        {
            var skillConfig = GBattleSkillConfig.getG(skillLevelId);
            if (!skillLevelGroup.TryGetValue(skillConfig.skillid, out var tmpList))
            {
                tmpList = new List<GBattleSkillConfig>();
                skillLevelGroup[skillConfig.skillid] = tmpList;
            }
            tmpList.Add(skillConfig);
        });
    }

    /// <summary>
    /// 技能配置列表
    /// </summary>
    /// <param name="baseSkillId"></param>
    /// <returns></returns>
    public static List<GBattleSkillConfig> getSkillConfigList(int baseSkillId)
    {
        return skillLevelGroup.TryGetValue(baseSkillId, out var tmpList) ? tmpList : new List<GBattleSkillConfig>();
    }
}