#if !BESTHTTP_DISABLE_SIGNALR_CORE
using System;

namespace BestHTTP.SignalRCore.Messages
{
    public struct Completion
    {
        public MessageTypes type;
        public string invocationId;
    }

    public struct CompletionWithResult
    {
        public MessageTypes type;
        public string invocationId;
        public object result;
    }

    public struct CompletionWithError
    {
        public MessageTypes type;
        public string invocationId;
        public string error;
    }

    public struct StreamItemMessage
    {
        public MessageTypes type;
        public string invocationId;
        public object item;
    }

    public struct InvocationMessage
    {
        public MessageTypes type;
        public string invocationId;
        public bool nonblocking;
        public string target;
        public object[] arguments;
    }

    public struct UploadInvocationMessage
    {
        public MessageTypes type;
        public string invocationId;
        public bool nonblocking;
        public string target;
        public object[] arguments;
        public string[] streamIds;
    }

    [PlatformSupport.IL2CPP.Preserve]
    public struct CancelInvocationMessage
    {
        [PlatformSupport.IL2CPP.Preserve] public MessageTypes type { get { return MessageTypes.CancelInvocation; } }
        [PlatformSupport.IL2CPP.Preserve] public string invocationId;
    }

    [PlatformSupport.IL2CPP.Preserve]
    public struct PingMessage
    {
        [PlatformSupport.IL2CPP.Preserve] public MessageTypes type { get { return MessageTypes.Ping; } }
    }

    [PlatformSupport.IL2CPP.Preserve]
    public struct CloseMessage
    {
        [PlatformSupport.IL2CPP.Preserve] public MessageTypes type { get { return MessageTypes.Close; } }
    }

    [PlatformSupport.IL2CPP.Preserve]
    public struct CloseWithErrorMessage
    {
        [PlatformSupport.IL2CPP.Preserve] public MessageTypes type { get { return MessageTypes.Close; } }
        [PlatformSupport.IL2CPP.Preserve] public string error;
    }
}
#endif
