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
        addStateObject(EnumBattleState.beginBattle, new UIBattleBeginStateObj());
        addStateObject(EnumBattleState.battleIn, new SceneBattleInStateObj());
        addStateObject(EnumBattleState.endBattle, new SceneBattleInEndStateObj());
        addStateObject(EnumBattleState.end, new UIBattleFinishStateObj());
        addStateObject(EnumBattleState.inEvent, new UIBattleInEventStateObj());
        addStateObject(EnumBattleState.selectCard, new SceneSelectCardStateObj());
        addStateObject(EnumBattleState.newTurret, new SceneNewTurretStateObj());
        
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
}