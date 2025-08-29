/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class LayerBattleLogic : IStateTargetObject
{
    private void onUpdateBattleState(int sysState)
    {
        if (
            // ready 状态切换到战斗状态必须经过load状态
            (_stateHelper.curState <= EnumBattleState.ready || _stateHelper.curState == EnumBattleState.end) &&
            sysState != EnumSysBattleState.finish &&
            sysState != EnumSysBattleState.destory &&
            sysState != EnumSysBattleState.none
        )
        {
            _stateHelper.alterState(EnumBattleState.load);
            // model.stateController.selectedIndex = EnumBattleUIState.battle;
        }

        //这里没有用 else if 是因为load状态会锁定状态机，后续状态排队切换。
        //load状态不属于业务状态，只是界面需要。所以最终状态应该是与业务保持对应的状态

        if (sysState == EnumSysBattleState.beginBattle)
        {
            _stateHelper.alterState(EnumBattleState.beginBattle);
        }
        else if (sysState is EnumSysBattleState.inBattle)
        {
            _stateHelper.alterState(EnumBattleState.battleIn);
        }
        else if (sysState is EnumSysBattleState.inEvent)
        {
            _stateHelper.alterState(EnumBattleState.inEvent);
        }
        else if (sysState is EnumSysBattleState.endBattle)
        {
            _stateHelper.alterState(EnumBattleState.endBattle);
        }
        else if (sysState is EnumSysBattleState.finish)
        {
            _stateHelper.alterState(EnumBattleState.end);
        }
        else if (sysState is EnumSysBattleState.move)
        {
            _stateHelper.alterState(EnumBattleState.move);
        }

#if UNITY_EDITOR
        Ctrl.log("[UIBattleLogic] 系统:" + (sysState == 0 ? "null" : EnumSysBattleStateStr.desDict[sysState]) + " 界面:" +
                 (_stateHelper.curState == 0 ? "null" : EnumBattleStateStr.desDict[_stateHelper.curState]) + " 目标:" +
                 (_stateHelper.targetState == 0 ? "null" : EnumBattleStateStr.desDict[_stateHelper.targetState]));
#endif
    }
}