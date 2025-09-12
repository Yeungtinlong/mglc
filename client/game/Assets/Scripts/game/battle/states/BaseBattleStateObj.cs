using ShineEngine;

public partial class BaseBattleStateObj : AStateObject<BattleHandle>, IStateHandle, IStateLock
{
    private BaseBattleModelObj _modelObj;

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

    protected BaseBattleStateObj(BaseBattleModelObj obj)
    {
        _modelObj = obj;
        if (obj != null)
        {
            obj.bindTargetFunc = () => { return targetObject; };
            obj.stateLock = this;
        }
    }

    public sealed override void onEnter()
    {
        base.onEnter();
        doEnter();
        _modelObj?.doEnter();
    }

    public sealed override void onUpdate(int dt)
    {
        base.onUpdate(dt);
        doUpdate(dt);
        _modelObj?.doUpdate(dt);
    }

    public sealed override void onExit()
    {
        base.onExit();
        doExit();
        _modelObj?.doExit();
    }

    public sealed override void onDispose()
    {
        base.onDispose();
        doDispose();
        _modelObj?.doDispose();
    }

    public virtual void doEnter()
    {
    }

    public virtual void doUpdate(int dt)
    {
    }

    public virtual void doExit()
    {
    }

    public virtual void doDispose()
    {
        if (_modelObj != null)
        {
            _modelObj = null;
        }
    }
}