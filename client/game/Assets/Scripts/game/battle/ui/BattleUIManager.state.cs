public partial class BattleUIManager
{
    /// <summary>
    /// 战斗状态更新
    /// </summary>
    /// <param name="sysState"></param>
    public void onUpdateBattleState(int sysState)
    {
        if (sysState == EnumSysBattleState.init) // 初始化
        {
            _stateHelper.alterState(EnumBattleState.init);
        }
        else if (sysState == EnumSysBattleState.beginBattle) // 战斗开始
        {
            _stateHelper.alterState(EnumBattleState.beginBattle);
        }
        else if (sysState == EnumSysBattleState.inBattle) // 战斗中
        {
            _stateHelper.alterState(EnumBattleState.battleIn);
        }
        else if (sysState == EnumSysBattleState.endBattle) // 战斗结束
        {
            _stateHelper.alterState(EnumBattleState.endBattle);
        }
        else if (sysState == EnumSysBattleState.selectCard) // 三选一
        {
            _stateHelper.alterState(EnumBattleState.selectCard);
        }
        else if (sysState == EnumSysBattleState.newTurret) // 建造炮台
        {
            _stateHelper.alterState(EnumBattleState.newTurret);
        }
        else if (sysState == EnumSysBattleState.viewBattleInfo) // 查看战斗信息
        {
            _stateHelper.alterState(EnumBattleState.viewBattleInfo);
        }
        else if (sysState == EnumSysBattleState.selectPedestal) // 选基座
        {
            _stateHelper.alterState(EnumBattleState.selectPedestal);
        }
        else if (sysState == EnumSysBattleState.pauseBattle) // 暂停
        {
            _stateHelper.alterState(EnumBattleState.pauseBattle);
        }
        else if (sysState == EnumSysBattleState.showMonster) // 显示怪物
        {
            _stateHelper.alterState(EnumBattleState.showMonster);
        }
        else if (sysState == EnumSysBattleState.showNewMonster) // 显示新怪物
        {
            _stateHelper.alterState(EnumBattleState.showNewMonster);
        }
        else if (sysState == EnumSysBattleState.startStationView) // 起始站台查看
        {
            _stateHelper.alterState(EnumBattleState.startStationView);
        }
        else if (sysState == EnumSysBattleState.startStationViewCameraMove) // 起始站台查看结束，移动相机
        {
            _stateHelper.alterState(EnumBattleState.startStationCameraMove);
        }
        else if (sysState == EnumSysBattleState.relive) // 复活
        {
            _stateHelper.alterState(EnumBattleState.relive);
        }
        else if (sysState == EnumSysBattleState.main) // 主界面
        {
            _stateHelper.alterState(EnumBattleState.main);
        }
        else if (sysState == EnumSysBattleState.mainUIHide) // 战斗开始主界面隐藏
        {
            _stateHelper.alterState(EnumBattleState.mainUIHide);
        }
        else if (sysState == EnumSysBattleState.mainTrainMove) // 战斗开始主界面火车移动
        {
            _stateHelper.alterState(EnumBattleState.mainTrainMove);
        }
    }
}