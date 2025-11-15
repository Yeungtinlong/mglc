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
        if (battleMode == EnumBattleMode.level)
        {
            addStateObject(EnumSysBattleState.init, new BattleInitStateObj(new LevelBattleModeInitStateObj()));
            addStateObject(EnumSysBattleState.move, new BattleMoveStateObj(null));
            addStateObject(EnumSysBattleState.beginBattle, new BattleBeginStateObj(null));
            addStateObject(EnumSysBattleState.inBattle, new BattleInStateObj(null));
            addStateObject(EnumSysBattleState.pauseBattle, new BattlePauseStateObj(null));
            addStateObject(EnumSysBattleState.selectCard, new BattleSelectCardStateObj(null));
            addStateObject(EnumSysBattleState.newTurret, new BattleNewTurretStateObj(null));
            addStateObject(EnumSysBattleState.endBattle, new BattleEndStateObj(new LevelBattleModeEndStateObj()));
            addStateObject(EnumSysBattleState.finish, new BattleFinishStateObj(null));
            addStateObject(EnumSysBattleState.destory, new BattleDestoryStateObj(null));
            addStateObject(EnumSysBattleState.viewBattleInfo, new BattleViewBattleInfoStateObj(null));
            addStateObject(EnumSysBattleState.selectPedestal, new BattleSelectPedestalStateObj(null));
            addStateObject(EnumSysBattleState.showMonster, new BattleShowMonsterStateObj(null));
            addStateObject(EnumSysBattleState.showNewMonster, new BattleShowNewMonsterStateObj(null));
            addStateObject(EnumSysBattleState.startStationView, new BattleStartStationViewStateObj(null));
            addStateObject(EnumSysBattleState.startStationViewCameraMove, new BattleStartStationViewMoveCameraStateObj(null));
            addStateObject(EnumSysBattleState.relive, new BattleReliveStateObj(null));
        }
    }

    /// <summary>
    /// 是否战斗中
    /// </summary>
    /// <returns></returns>
    public bool isBattleing()
    {
        return curState == EnumSysBattleState.inBattle;
    }

    /// <summary>
    /// 是否起始站台查看
    /// </summary>
    /// <returns></returns>
    public bool isStartStationView()
    {
        return curState == EnumSysBattleState.startStationView;
    }
}