using System;
using ShineEngine;

/// <summary>
/// 初始化状态
/// </summary>
public class BaseUIBattleStateObj : AStateObject<LayerBattleLogic>
{
#if UNITY_EDITOR
    public static bool isDebug = true;
#else
    public static bool isDebug = false;
#endif


    public override void onEnter()
    {
        base.onEnter();
        
    }


    /// <summary>
    /// 当前动态数据
    /// </summary>
    /// <returns></returns>
    protected DYBattleData dyData()
    {
        return DYBattleData.serialData(targetObject.showData.battleSerialId);
    }

    /// <summary>
    /// 当前服务器数据
    /// </summary>
    /// <returns></returns>
    protected BattleData saveData()
    {
        return GPlayer.data.adventure.runningBattleDict[targetObject.showData.battleSerialId];
    }

    /// <summary>
    /// 战斗id
    /// </summary>
    protected int battleSerialId => (int) targetObject.showData.battleSerialId;

    protected void showLog(params object[] args)
    {
        if (isDebug)
        {
            Ctrl.log(args);
        }
    }

    public void refreshBg()
    {
        
    }
}