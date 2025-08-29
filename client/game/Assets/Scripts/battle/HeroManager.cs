using System.Collections.Generic;
using ShineEngine;

public partial class HeroManager : UnitManager
{
    // Start is called before the first frame update
    public HeroManager(SceneVariants sceneVariants)
    {
        this.sceneVariants = sceneVariants;
    }

    /// <summary>
    /// 创建英雄ChaState
    /// </summary>
    /// <param name="sceneVariants"></param>
    /// <param name="createChaBattleData"></param>
    /// <param name="eventList"></param>
    /// <returns></returns>
    public ChaState createHeroUnit(SceneVariants sceneVariants, CreateChaBattleData createChaBattleData, List<BattlePlayerEventData> eventList = null, float startTimePiece = 0)
    {
        Dictionary<long, ChaState> mainCharacters = this.unitCharacters;
        ChaState mcs = base.createUnit(sceneVariants, createChaBattleData, eventList, startTimePiece);
        mainCharacters[createChaBattleData.posStationIndex] = mcs;
        return mcs;
    }

    
    
    
    /// <summary>
    /// 释放玩家的主动技能
    /// </summary>
    /// <param name="skillId"></param>
    public int castManualSkillObj(int skillId)
    {
        foreach (var unit in unitCharacters.Values)
        {
            if (unit.unitType == EnumBattleUnitType.mainHero)
            {
                return unit.castManualSkillObj(skillId);
            }
        }
        
        return -1;
    }

    /// <summary>
    /// 主角技能是否自动释放
    /// </summary>
    /// <param name="autoCast"></param>
    public void setBattleManualSkillAutoCast(bool autoCast)
    {
        foreach (var unit in unitCharacters.Values)
        {
            if (unit.unitType == EnumBattleUnitType.mainHero)
            {
                unit.dynamicData.autoCast = autoCast;
            }
        }
    }
}