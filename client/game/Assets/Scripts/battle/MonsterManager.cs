using System.Collections.Generic;
using ShineEngine;

public partial class MonsterManager : UnitManager
{
    // Start is called before the first frame update
    public MonsterManager(SceneVariants sceneVariants)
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
    public ChaState createMonsterUnit(SceneVariants sceneVariants, CreateChaBattleData createChaBattleData,List<BattlePlayerEventData> eventList = null,float startTimePiece = 0)
    {
        Dictionary<long, ChaState> mainCharacters = this.unitCharacters;
        ChaState mcs = base.createUnit(sceneVariants,createChaBattleData,eventList,startTimePiece);
        mainCharacters[createChaBattleData.posStationIndex] = mcs;
        return mcs;
    }
   
}