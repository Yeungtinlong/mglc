using System.Collections.Generic;
using ShineEngine;

public class GBattleCardConfigEx: IConfigEx
{
    public static List<int> cardIdList = new ();

    // 战斗技能Id对应卡牌Id
    public static Dictionary<int, int> battleSkillIdDict = new ();
    
    public void onInit()
    {
        var allBattleCardCfg = GBattleCardConfig.getGDic();
        allBattleCardCfg.forEachValue((cfg) =>
        {
            cardIdList.Add(cfg.key);

            foreach (var buffArr in cfg.buffArr)
            {
                if (buffArr.Length > 1)
                {
                    battleSkillIdDict.Add(buffArr[1], cfg.key);
                }
            }
        });
        cardIdList.Sort();
    }

    /// <summary>
    /// 战斗技能Id对应卡牌Id
    /// </summary>
    /// <param name="battleSkillId"></param>
    /// <returns></returns>
    public static int getCardIdByBattleSkillId(int battleSkillId)
    {
        battleSkillIdDict.TryGetValue(battleSkillId, out var cardId);
        return cardId;
    }
}