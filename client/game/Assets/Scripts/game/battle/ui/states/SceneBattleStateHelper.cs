using ShineEngine;

/// <summary>
/// 场景状态机
/// </summary>
public class SceneBattleStateHelper : ASingleStateHelper<BattleUIManager>
{
    public SceneBattleStateHelper(BattleUIManager targetObj) : base(targetObj)
    {
        addStateObject(EnumBattleState.init, new SceneBattleInitStateObj());
        addStateObject(EnumBattleState.load, new SceneBattleLoadStateObj());
        addStateObject(EnumBattleState.initScene, new SceneBattleInitSceneStateObj());
        addStateObject(EnumBattleState.beginBattle, new SceneBattleBeginStateObj());
        addStateObject(EnumBattleState.battleIn, new SceneBattleInStateObj());
        addStateObject(EnumBattleState.endBattle, new SceneBattleEndStateObj());
        addStateObject(EnumBattleState.end, new UIBattleFinishStateObj());
        addStateObject(EnumBattleState.inEvent, new UIBattleInEventStateObj());
        addStateObject(EnumBattleState.selectCard, new SceneSelectCardStateObj());
        addStateObject(EnumBattleState.newTurret, new SceneNewTurretStateObj());
        addStateObject(EnumBattleState.viewBattleInfo, new SceneViewBattleInfoStateObj());
        addStateObject(EnumBattleState.selectPedestal, new SceneSelectPedestalStateObj());
        addStateObject(EnumBattleState.destory, new SceneDestoryStateObj());
        addStateObject(EnumBattleState.pauseBattle, new ScenePauseStateObj());
        addStateObject(EnumBattleState.showMonster, new SceneShowMonsterStateObj());
        addStateObject(EnumBattleState.showNewMonster, new SceneShowNewMonsterStateObj());
        addStateObject(EnumBattleState.startStationView, new SceneBattleStartStationViewStateObj());
        addStateObject(EnumBattleState.startStationCameraMove, new SceneBattleStartStationCameraMoveStateObj());
        addStateObject(EnumBattleState.relive, new SceneBattleReliveStateObj());
        addStateObject(EnumBattleState.main, new SceneBattleMainStateObj()); 
        addStateObject(EnumBattleState.mainUIHide, new SceneBattleMainUIHideStateObj());
        addStateObject(EnumBattleState.mainTrainMove, new SceneBattleMainTrainMoveStateObj());
        
        alterState(EnumBattleState.none);
    }

    /// <summary>
    /// 战斗中
    /// </summary>
    /// <returns></returns>
    public bool isBattle()
    {
        return curState == EnumBattleState.battleIn;
    }

    /// <summary>
    /// 新建炮台
    /// </summary>
    /// <returns></returns>
    public bool isNewTurret()
    {
        return curState == EnumBattleState.newTurret;
    }

    /// <summary>
    /// 选择基座
    /// </summary>
    /// <returns></returns>
    public bool isSelectPedestal()
    {
        return curState == EnumBattleState.selectPedestal;
    }
}