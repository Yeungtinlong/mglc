using ShineEngine;

/// <summary>
/// 初始化状态
/// </summary>
public partial class BaseUIBattleStateObj : AStateObject<BattleUIManager>
{
#if UNITY_EDITOR
    public static bool isDebug = true;
#else
    public static bool isDebug = false;
#endif

    public override void onUpdate(int dt)
    {
        base.onUpdate(dt);
    }
    public override void onExit()
    {
        base.onExit();
    }

    /// <summary>
    /// 当前动态数据
    /// </summary>
    /// <returns></returns>
    protected DYBattleData dyData()
    {
        return DYBattleData.shareData();
    }

    protected void showLog(params object[] args)
    {
        if (isDebug)
        {
            Ctrl.log(args);
        }
    }
}