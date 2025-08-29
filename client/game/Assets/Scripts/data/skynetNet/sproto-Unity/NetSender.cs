using System.Collections.Generic;
using Sproto;


public delegate void RpcRspHandler(SprotoTypeBase rpcRsp);

public class rpcTime
{
	public rpcTime(long sess,int timeflg)
	{
		session = sess;
		timerFlg = timeflg;
	}
	public long session;
	public int timerFlg;
}

public class NetSender
{
    private static long session;
    private static Dictionary<long, RpcRspHandler> rpcRspHandlerDict;
    public static List<rpcTime> rpcRspHandlerDictTimer;

    public static void Init()
    {
        rpcRspHandlerDict = new Dictionary<long, RpcRspHandler>();
        rpcRspHandlerDictTimer = new List<rpcTime>();
    }

    public static void Send<T>(SprotoTypeBase rpcReq = null, RpcRspHandler rpcRspHandler = null)
    {
        if (rpcRspHandler != null)
        {
            session++;
            AddHandler(session, rpcRspHandler);
            //Debug.Log("send session=====： "+session);
#if !NETCOREAPP
            NetCore.Send<T>(rpcReq, session);
#endif
        }
        else
        {
#if !NETCOREAPP
            NetCore.Send<T>(rpcReq);
#endif

        }
    }

    public static void SendTimeOut<T>(SprotoTypeBase rpcReq = null, RpcRspHandler rpcRspHandler = null)
    {
	    if (rpcRspHandler != null)
	    {
		    session++;
		    AddHandlerEx(session, rpcRspHandler);

#if !NETCOREAPP
		    NetCore.Send<T>(rpcReq, session);
#endif
	    }
	    else
	    {
#if !NETCOREAPP
		    NetCore.Send<T>(rpcReq);
#endif

	    }
    }

    private static void AddHandler(long session, RpcRspHandler rpcRspHandler)
    {
        rpcRspHandlerDict.Add(session, rpcRspHandler);
    }

    private static void AddHandlerEx(long session, RpcRspHandler rpcRspHandler)
    {
	    rpcRspHandlerDict.Add(session, rpcRspHandler);
	    rpcRspHandlerDictTimer.Add(new rpcTime(session,1));
    }

    private static void RemoveHandler(long session)
    {
        if (rpcRspHandlerDict.ContainsKey(session))
        {
            rpcRspHandlerDict.Remove(session);

            RemoveRpclist(session);
        }
    }

    private static void RemoveHandlerEx(long session)
    {
	    if (rpcRspHandlerDict.ContainsKey(session))
	    {
		    rpcRspHandlerDict.Remove(session);
	    }
    }

    private static void RemoveRpclist(long session)
    {
	    for (int i = 0; i < rpcRspHandlerDictTimer.Count; i++)
	    {
		    if (rpcRspHandlerDictTimer[i].session == session)
		    {
			    rpcRspHandlerDictTimer.RemoveAt(i);
				return;
		    }
	    }
    }

    public static RpcRspHandler GetHandler(long session)
    {
        RpcRspHandler rpcRspHandler;
        rpcRspHandlerDict.TryGetValue(session, out rpcRspHandler);
        RemoveHandler(session);
        return rpcRspHandler;
    }

    public static RpcRspHandler GetHandlerEx(long session)
    {
	    RpcRspHandler rpcRspHandler;
	    rpcRspHandlerDict.TryGetValue(session, out rpcRspHandler);
	    RemoveHandlerEx(session);
	    return rpcRspHandler;
    }

    public static void CheckRpcTimeOut()
    {
	    for (int i = 0; i < rpcRspHandlerDictTimer.Count; i++)
	    {
		    rpcRspHandlerDictTimer[i].timerFlg++;
	    }
    }

}
