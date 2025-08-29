using System;

public class BaseBattleModelObj : IStateHandle, IStateLock
{
    private BattleHandle _targetObject;

    public BattleHandle targetObject
    {
        get { return _bindTargetFunc(); }
    }

    private Func<BattleHandle> _bindTargetFunc;

    public Func<BattleHandle> bindTargetFunc
    {
        set { _bindTargetFunc = value; }
    }

    private IStateLock _stateLock;

    public IStateLock stateLock
    {
        set { _stateLock = value; }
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
    }

    public void retainLock()
    {
        _stateLock?.retainLock();
    }

    public void releaseLock()
    {
        _stateLock?.releaseLock();
    }
}