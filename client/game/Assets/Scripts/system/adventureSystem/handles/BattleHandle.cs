using System;
using ShineEngine;

/// <summary>
/// 战斗处理器
/// </summary>
public class BattleHandle : IBattleHandle
{
    private readonly long _serialId;
    public long serialId => _serialId;

    private BattleStateHelper _stateHelper;
    public BattleStateHelper stateHelper => _stateHelper;

    public BattlePlayerHandle battlePlayerHandle;

    public BattleHandle(long serialId)
    {
        _serialId = serialId;
        battlePlayerHandle = new BattlePlayerHandle(serialId);
    }

    public void setStateHelper(BattleStateHelper stateHelper)
    {
        _stateHelper = stateHelper;
    }
    
    public bool isVield()
    {
        return true;
    }
    
    /// <summary>
    /// 动态数据获取
    /// </summary>
    /// <returns></returns>
    public DYBattleData dyData()
    {
        return DYBattleData.serialData(serialId);
    }
    
    /// <summary>
    /// 动态数据获取
    /// </summary>
    /// <returns></returns>
    public BattleData saveData()
    {
        return GPlayer.data.adventure.runningBattleDict[serialId];
    }

    public int getCurBattleResult()
    {
        int battleResult = getCurBattleExitOrTimeOut();
        
        //主动退出
        if (battleResult != -1)
        {
            return battleResult;
        }

        if (dyData().roundNum > dyData().playIndex + 1 && dyData().playResult)
        {
            battleResult = EnumBattleResultState.battleing;
        }
        else
        {
            //通关
            if(dyData().playResult)
            {
                battleResult = EnumBattleResultState.victory;
            }
            //没有战斗到结束
            else
            {
                battleResult = EnumBattleResultState.fail;
            }
                 
        }

        return battleResult;
    }
    
    /// <summary>
    /// 战斗是否超时
    /// </summary>
    /// <returns></returns>
    public int getCurBattleExitOrTimeOut()
    {
        int battleResult = -1;
        
        //主动退出
        if (dyData().exit)
        {
            battleResult = EnumBattleResultState.exit;
        }
        
        //超时
        else if (dyData().maxBattleTime > 0 && dyData().battleTime >= dyData().maxBattleTime)
        {
            battleResult = EnumBattleResultState.fail;
        }


        return battleResult;
    }

    /// <summary>
    /// 后续处理，客户端进入下个阶段
    /// </summary>
    public virtual void handleClientState()
    {
        var battleResult = getCurBattleResult();
        if (battleResult == EnumBattleResultState.battleing)
        {
            stateHelper.alterState(EnumSysBattleState.move);
        }
        else if (battleResult == EnumBattleResultState.victory || battleResult == EnumBattleResultState.fail ||
                 battleResult == EnumBattleResultState.exit || battleResult == EnumBattleResultState.timeOver)
        {
            stateHelper.alterState(EnumSysBattleState.finish);
        }
        else
        {
            Ctrl.errorLog("[战斗状态错误]" + battleResult + "  " + dyData().serialID);
        }
    }

    public void dispose()
    {
        _stateHelper.dispose();
        _stateHelper = null;
        DYBattleData.clearSerialData(serialId);
    }
}