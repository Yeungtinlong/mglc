#if !NETCOREAPP
using System;

using System.IO;
using System.Threading;
// #if UNITY_EDITOR
using System.Net.Sockets;
// #endif
using System.Collections.Generic;
using Sproto;
using SprotoType;
using UnityEngine;
using BestHTTP;
using BestHTTP.WebSocket;
using ShineEngine;

public delegate void SocketConnected();


public class NetCore
{

#if UNITY_EDITOR
	private static bool _isUseWBSocket = false;
	public static bool isUseWBSocket
	{
		get
		{

			try
			{
				string gameserverName = MainC.save.getString("_gameserver_name", "");

				return gameserverName.IndexOf("正式服") > -1 || gameserverName.IndexOf("预览服") > -1 || _isUseWBSocket;
			}
			catch (Exception e)
			{
				return _isUseWBSocket;

			}

		}
		set => _isUseWBSocket = value;
	}
#else
		public static bool isUseWBSocket = true;
#endif

	private static WebSocket webSocket;
#if UNITY_EDITOR
	private static Socket socket;
#endif
    public static bool logined;
    public static bool enabled;

    private static int CONNECT_TIMEOUT = 3000;
    public static int RPC_TIMEOUT = 500;
    private static ManualResetEvent TimeoutObject;

    public static Queue<byte[]> recvQueue = new Queue<byte[]>();

    private static SprotoPack sendPack = new SprotoPack();
    private static SprotoPack recvPack = new SprotoPack();

    private static SprotoStream sendStream = new SprotoStream();
    private static SprotoStream recvStream = new SprotoStream();

    private static ProtocolFunctionDictionary protocol = Protocol.Instance.Protocol;
    private static Dictionary<long, ProtocolFunctionDictionary.typeFunc> sessionDict;

    private static AsyncCallback connectCallback = new AsyncCallback(Connected);
    private static AsyncCallback receiveCallback = new AsyncCallback(Receive);

    public static void Init()
    {
        byte[] receiveBuffer = new byte[1 << 16];
        recvStream.Write(receiveBuffer, 0, receiveBuffer.Length);
        recvStream.Seek(0, SeekOrigin.Begin);

        sessionDict = new Dictionary<long, ProtocolFunctionDictionary.typeFunc>();
    }

    public static void Connect(string host, int port, SocketConnected socketConnected)
    {
        Disconnect();

#if UNITY_EDITOR
        socket = new Socket(AddressFamily.InterNetwork, SocketType.Stream, ProtocolType.Tcp);
        socket.BeginConnect(host, port, connectCallback, socket);
#endif
        TimeoutObject = new ManualResetEvent(false);
        TimeoutObject.Reset();

        if (TimeoutObject.WaitOne(CONNECT_TIMEOUT, false))
        {
            Receive();
            socketConnected();
        }
        else
        {
            Ctrl.log("Connect Timeout");
        }
    }

    private static void Connected(IAsyncResult ar)
    {
#if UNITY_EDITOR
        socket.EndConnect(ar);
#endif
        TimeoutObject.Set();
    }

    public static void Disconnect()
    {
        if (connected)
        {
#if UNITY_EDITOR
            socket.Close();
            socket = null;
#endif
        }
    }

    public static bool connected
    {
        get
        {

	        if (isUseWBSocket)
	        {
		        return webSocket != null && webSocket.IsOpen;
	        }
	        else
	        {
#if UNITY_EDITOR
		        return socket != null && socket.Connected;
#else
				return false;
#endif
	        }
// #if UNITY_WEBGL || UNITY_EDITOR
// 	        return webSocket != null && webSocket.IsOpen;
// #else
// 			return socket != null && socket.Connected;
// #endif

        }
    }

    public static void DestoryWebSocket()
    {
	    if (webSocket != null)
	    {
		    webSocket.Close();
		    webSocket.OnClosed = null;
		    webSocket.OnMessage = null;
		    webSocket.OnBinary = null;
		    webSocket.OnError = null;
		    webSocket.OnOpen = null;
		    webSocket = null;
		    Ctrl.log("[NetCore] 销毁连接");
	    }
    }

    public static Action<WebSocket> openBackCall;
    public static Action<WebSocket,string> errorBackCall;
    public static void ConnectWB(string addres,Action<WebSocket> onopen,Action<WebSocket,string> onerror)
    {
	    DestoryWebSocket();

	    // Create the WebSocket instance
	    webSocket = new WebSocket(new Uri(addres));

#if !UNITY_WEBGL || UNITY_EDITOR
	    webSocket.StartPingThread = true;

#if !BESTHTTP_DISABLE_PROXY
	    if (HTTPManager.Proxy != null)
		    webSocket.OnInternalRequestCreated = (ws, internalRequest) => internalRequest.Proxy = new HTTPProxy(HTTPManager.Proxy.Address, HTTPManager.Proxy.Credentials, false);
#endif
#endif

	    openBackCall = onopen;
	    errorBackCall = onerror;
	    webSocket.OnOpen += OnOpen;
	    //webSocket.OnMessage += OnMessageReceived;
	    webSocket.OnBinary += OnMessageReceived;	//接收二进制流
	     webSocket.OnClosed += OnClosed;
	     webSocket.OnError += OnError;

	    // Start connecting to the server
	    webSocket.Open();

    }


    public static void OnOpen(WebSocket ws)
    {
	    Ctrl.log("WebSocket===================OnOpen");
	    openBackCall(ws);
    }

    public static void OnClosed(WebSocket ws, UInt16 code, string message)
    {

	    Ctrl.log("WebSocket===================OnClosed | "+message + " | "+code);
	    webSocket = null;

    }
    public static void OnError(WebSocket ws, string error)
    {
	    Ctrl.errorLog("WebSocket===================OnError | "+error);
	    errorBackCall(ws, error);
	    webSocket = null;
    }
    public static void OnMessageReceived(WebSocket ws, byte[] message)
    {
	    //Ctrl.errorLog("WebSocket===================OnMessageReceived1 | "+message);

	    NetCore.recvQueue.Enqueue(message);
    }


    public static void DisconnectWB()
    {
	    if (webSocket != null && webSocket.IsOpen)
	    {
		    Ctrl.log("WebSocket===================Close ");
		    webSocket.Close(1000, "Bye!");
		    webSocket = null;
	    }
    }
    public static void Send<T>(SprotoTypeBase rpc = null, long? session = null)
    {
        Send(rpc, session, protocol[typeof(T)]);
    }

    private static int MAX_PACK_LEN = (1 << 16) - 1;
    private static void Send(SprotoTypeBase rpc, long? session, int tag)
    {
        if (!connected || !enabled)
        {
            return;
        }

        package pkg = new package();
        pkg.type = tag;

        if (session != null)
        {
            pkg.session = (long)session;
            sessionDict.Add((long)session, protocol[tag].Response.Value);
        }

        sendStream.Seek(0, SeekOrigin.Begin);
        int len = pkg.encode(sendStream);
        if (rpc != null)
        {
            len += rpc.encode(sendStream);
        }

        byte[] data = sendPack.pack(sendStream.Buffer, len);
        if (data.Length > MAX_PACK_LEN)
        {
            Ctrl.log("data.Length > " + MAX_PACK_LEN + " => " + data.Length);
            return;
        }

        sendStream.Seek(0, SeekOrigin.Begin);
        sendStream.WriteByte((byte)(data.Length >> 8));
        sendStream.WriteByte((byte)data.Length);
        sendStream.Write(data, 0, data.Length);

        try {

	        if (webSocket != null)
	        {
		        webSocket.Send(sendStream.Buffer,2,(ulong)sendStream.Position-2);
	        }
	        else
	        {
#if UNITY_EDITOR
		        socket.Send(sendStream.Buffer, sendStream.Position, SocketFlags.None);
#endif
	        }


        }
        catch (Exception e) {
            Ctrl.errorLog(e.ToString());
        }
    }

    private static int receivePosition;
    public static void Receive(IAsyncResult ar = null)
    {
        if (!connected)
        {
            return;
        }

        if (ar != null)
        {
            try {
#if UNITY_EDITOR
                receivePosition += socket.EndReceive(ar);
#endif
            }
            catch (Exception e) {
                Ctrl.errorLog(e.ToString());
            }
        }

        int i = recvStream.Position;
        while (receivePosition >= i + 2)
        {
            int length = (recvStream[i] << 8) | recvStream[i+1];

            int sz = length + 2;
            if (receivePosition < i + sz)
            {
                break;
            }

            recvStream.Seek(2, SeekOrigin.Current);

            if (length > 0)
            {
                byte[] data = new byte[length];
                recvStream.Read(data, 0, length);
                recvQueue.Enqueue(data);
            }

            i += sz;
        }

        if (receivePosition == recvStream.Buffer.Length)
        {
            recvStream.Seek(0, SeekOrigin.End);
            recvStream.MoveUp(i, i);
            receivePosition = recvStream.Position;
            recvStream.Seek(0, SeekOrigin.Begin);
        }

        try {
#if UNITY_EDITOR
            socket.BeginReceive(recvStream.Buffer, receivePosition,
                recvStream.Buffer.Length - receivePosition,
                SocketFlags.None, receiveCallback, socket);
#endif
        }
        catch (Exception e) {
            Ctrl.errorLog(e.ToString());
        }
    }

    public static void Dispatch()
    {
	    NetSender.CheckRpcTimeOut();

        package pkg = new package();

        if (recvQueue.Count > 20)
        {
            Ctrl.log("recvQueue.Count: " + recvQueue.Count);
        }

        while (recvQueue.Count > 0)
        {
            byte[] data = recvPack.unpack(recvQueue.Dequeue());
            int offset = pkg.init(data);

            int tag = (int)pkg.type;
            long session = (long)pkg.session;

            if (pkg.HasType)
            {
                RpcReqHandler rpcReqHandler = NetReceiver.GetHandler(tag);
                if (rpcReqHandler != null)
                {
                    SprotoTypeBase rpcRsp = rpcReqHandler(protocol.GenRequest(tag, data, offset));
                    if (pkg.HasSession)
                    {
                        Send(rpcRsp, session, tag);
                    }
                }
            }
            else
            {
                RpcRspHandler rpcRspHandler = NetSender.GetHandler(session);
                if (rpcRspHandler != null)
                {
	                ProtocolFunctionDictionary.typeFunc GenResponse;
                    sessionDict.TryGetValue(session, out GenResponse);
                    rpcRspHandler(GenResponse(data, offset));
                    sessionDict.Remove(session);
                };
            }
        }


        for (int i = 0; i < NetSender.rpcRspHandlerDictTimer.Count; i++)
        {
	        if (NetSender.rpcRspHandlerDictTimer[i].timerFlg > RPC_TIMEOUT)
	        {
		        long tempsession = NetSender.rpcRspHandlerDictTimer[i].session;
		        //rpc超时
		        RpcRspHandler rpcRspHandler = NetSender.GetHandlerEx(tempsession);
		        if (rpcRspHandler != null)
		        {
			        ProtocolFunctionDictionary.typeFunc GenResponse;
			        sessionDict.TryGetValue(tempsession, out GenResponse);
			        rpcRspHandler(null);
			        sessionDict.Remove(tempsession);
		        };

		        NetSender.rpcRspHandlerDictTimer.RemoveAt(i);
		        --i;
	        }
        }


    }

}
#endif
