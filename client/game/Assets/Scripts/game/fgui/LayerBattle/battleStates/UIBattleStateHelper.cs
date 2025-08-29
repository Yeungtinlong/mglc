using ShineEngine;

/// <summary>
/// 游戏中心状态机
/// </summary>
public class UIBattleStateHelper : ASingleStateHelper<LayerBattleLogic>
{
    public UIBattleStateHelper(LayerBattleLogic targetObj) : base(targetObj)
    {
        addStateObject(EnumBattleState.load, new UIBattleLoadStateObj());
        addStateObject(EnumBattleState.ready, new UIBattleReadyStateObj());
        addStateObject(EnumBattleState.beginBattle, new UIBattleBeginStateObj());
        addStateObject(EnumBattleState.battleIn, new UIBattleInStateObj());
        addStateObject(EnumBattleState.endBattle, new UIBattleInEndStateObj());
        addStateObject(EnumBattleState.move, new UIBattleMoveStateObj());
        addStateObject(EnumBattleState.end, new UIBattleFinishStateObj());
        addStateObject(EnumBattleState.inEvent, new UIBattleInEventStateObj());
    }
}