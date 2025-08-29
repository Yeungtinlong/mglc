using ShineEngine;

public partial class ABattleModelObj : BaseBattleModelObj
{
#if UNITY_EDITOR
    private bool isDebug = true;
#else
    private bool isDebug = false;
#endif

    protected void showLog(params object[] args)
    {
        if (isDebug)
        {
            Ctrl.log(args);
        }
    }
    
    public override void doEnter()
    {
        base.doEnter();
    }
}