using System;
using ShineEngine;
using Sproto;

public partial class BaseBattleStateObj : AStateObject<BattleHandle>, IStateHandle, IStateLock
{
    /// <summary>
    /// 网络用循环请求等待时间
    /// </summary>
    private const int LOOP_REQUEST_WAIT_TIME = 2000;

    /// <summary>
    /// 等待时间
    /// </summary>
    private int _waitTime;

    /// <summary>
    /// 只回调一次的网络调用
    /// </summary>
    /// <param name="obj"></param>
    private Action<SprotoTypeBase,SprotoTypeBase> _onReceiveNetRequest;

    /// <summary>
    /// 记录发送请求
    /// </summary>
    private Action _doRequest;

    /// <summary>
    /// 重写这个方法接收协议结果
    /// </summary>
    /// <param name="rep"></param>
    protected virtual void onReceiveNetRequest(SprotoTypeBase req,SprotoTypeBase rep)
    {
        Ctrl.errorLog("[网络消息]","需要实现 virtual 方法以接收网络消息结果");
    }

    protected void chanelSendNetRequest()
    {
        _onReceiveNetRequest = null;
        _doRequest = null;
        _waitTime = 0;
    }

    /// <summary>
    /// 尝试重新发送协议，已确保一定能收到消息
    /// </summary>
    /// <param name="req"></param>
    /// <typeparam name="T"></typeparam>
    protected void tryLoopSendNetRequest<T>(SprotoTypeBase req)
    {
        if (_doRequest != null || _onReceiveNetRequest != null)
        {
            Ctrl.errorLog("[网络请求] 不可以重复发送网络请求", GetType().Name, targetObject.serialId);
            return;
        }

        _onReceiveNetRequest = onReceiveNetRequest;
        _doRequest = () =>
        {
            showLog("[网络请求] C2GS_EnterLevel 发送...");
            NetSender.Send<T>(req, (response) =>
            {
                showLog("[网络请求] ", typeof(T).Name, "收到结果", _onReceiveNetRequest == null ? "已经处理过，无需处理" : "可以处理结果");
                Action<SprotoTypeBase,SprotoTypeBase> tmpAc = _onReceiveNetRequest;
                _onReceiveNetRequest = null;
                _doRequest = null;
                tmpAc?.Invoke(req,response);
            });
        };
    }

    public virtual void doUpdate(int dt)
    {
        if (_onReceiveNetRequest != null && _doRequest != null)
        {
            if (_waitTime > 0)
            {
                _waitTime -= dt;
            }

            if (_waitTime <= 0)
            {
                _waitTime = LOOP_REQUEST_WAIT_TIME;
                _doRequest.Invoke();
            }
        }
    }

    public virtual void doExit()
    {
        _onReceiveNetRequest = null;
        _doRequest = null;
        _waitTime = 0;
    }
}