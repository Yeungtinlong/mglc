
using System.Collections;
using System.Collections.Generic;
using UnityEngine.Events;
using UnityEngine;

namespace Wb
{
#if UNITY_IOS
    internal class HbGroupIos : HbGroupBase
    {
        public override void init() { }

        public override void GetChatList()
        {
            IosBridge.GetChatList();
        }

        public override void GetWeChatInfo(int numWx)
        {
            IosBridge.GetWeChatInfo(numWx);
        }

        public override void GetHbGroupMsg(int queueNum, string sessionId)
        {
            IosBridge.GetHbGroupMsg(queueNum, sessionId);
        }

        public override void GetUserSysInfo(string userId) 
        { 
             IosBridge.GetUserSysInfo(userId);
        }  
    }
    
#endif
}