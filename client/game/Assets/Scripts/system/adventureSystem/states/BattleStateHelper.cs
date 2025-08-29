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
        var saveData = GPlayer.data.adventure.runningBattleDict[data.serialId];
        if (saveData == null)
        {
            Ctrl.errorLog("[BattleStateHelper] 战斗不存在 serialId:" + data.serialId);
            return;
        }

        if (saveData.mode == EnumBattleMode.normal)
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