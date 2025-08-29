using System.Collections.Generic;
using UnityEngine;

namespace Wb
{
    internal class HbGroupAndroid : HbGroupBase
    {
        public override void init() { }
        public override void GetChatList()
        {
            AndroidBridge.Instance.CallFun("getChatList");
        }

        public override void GetWeChatInfo(int numWx)
        {
            AndroidBridge.Instance.CallFun("getWeChatInfo", numWx);
        }

        public override void GetHbGroupMsg(int queueNum, string sessionId)
        {
            AndroidBridge.Instance.CallFun("getHbGroupMsg", queueNum, sessionId);
        }

        public override void GetUserSysInfo(string userId)
        {
            AndroidBridge.Instance.CallFun("getUserSysInfo", userId);
        }
    }
}