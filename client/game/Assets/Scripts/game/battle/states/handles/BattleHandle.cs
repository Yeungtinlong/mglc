/// <summary>
/// 战斗处理器
/// </summary>
public class BattleHandle : IBattleHandle
{
    private BattleStateHelper _stateHelper;
    public BattleStateHelper stateHelper => _stateHelper;

    public BattleHandle()
    {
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
        return DYBattleData.shareData();
    }

    public int getCurBattleResult()
    {
        int battleResult = getCurBattleExitOrTimeOut();
        
        //主动退出
        if (battleResult != -1)
        {
            return battleResult;
        }
        
        if (stateHelper.curState == EnumSysBattleState.inBattle)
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
            return EnumBattleResultState.exit;
        }
        
        if (dyData().maxBattleTime > 0 && dyData().battleTime >= dyData().maxBattleTime)
        {
            return EnumBattleResultState.fail;
        }

        return battleResult;
    }

    
    public void dispose()
    {
        _stateHelper.dispose();
        _stateHelper = null;
    }
}