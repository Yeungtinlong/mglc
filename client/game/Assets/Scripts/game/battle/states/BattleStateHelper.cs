using ShineEngine;

/// <summary>
/// 游戏中心状态机
/// </summary>
public class BattleStateHelper : ASingleQueueStateHelper<BattleHandle>
{
    public BattleStateHelper(BattleHandle data) : base(data)
    {
        data.setStateHelper(this);
        initModeStateObj(data);
    }

    /// <summary>
    /// 初始化模式状态
    /// </summary>
    private void initModeStateObj(BattleHandle data)
    {
        var battleMode = DYBattleData.shareData().battleMode;
        if (battleMode == EnumBattleMode.normal)
        {
            addStateObject(EnumSysBattleState.init, new BattleInitStateObj(new NormalBattleModeInitStateObj()));
            addStateObject(EnumSysBattleState.move, new BattleMoveStateObj(null));
            addStateObject(EnumSysBattleState.beginBattle, new BattleBeginStateObj(null));
            addStateObject(EnumSysBattleState.inBattle, new BattleInStateObj(null));
            addStateObject(EnumSysBattleState.inEvent, new BattleEventStateObj(null));
            addStateObject(EnumSysBattleState.endBattle, new BattleEndStateObj(new NormalBattleModeEndStateObj()));
            addStateObject(EnumSysBattleState.finish, new BattleFinishStateObj(null));
        }
    }
}