
using System;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.Events;

namespace Wb
{
    public class HbGroupManager : Extend.MonoSingleton<HbGroupManager, HbGroupBase>, Extend.SingletonInterface<HbGroupManager>
    {
        public void init()
        {
            if (mInterface == null)
            {
#if UNITY_ANDROID
                mInterface = new HbGroupAndroid();
#elif UNITY_IOS
                mInterface = new HbGroupIos();
#else
                mInterface = new HbGroupPc();
#endif
                mInterface.init();
            }
        }
        private Dictionary<string, Queue<HbGroupInfoCallback>> dicFunc = new Dictionary<string, Queue<HbGroupInfoCallback>>();
        public void getChatList(HbGroupInfoCallback callFun) { GetHbGroupInfo("get_session", callFun); mInterface.GetChatList(); }
        public void getWeChatInfo(int numWx, HbGroupInfoCallback callFun) { GetHbGroupInfo("get_wx", callFun); mInterface.GetWeChatInfo(numWx); }
        public void getHbGroupMsg(int queueNum, string sessionId, HbGroupInfoCallback callFun) {GetHbGroupInfo("send_msg", callFun); mInterface.GetHbGroupMsg(queueNum, sessionId); }
        public void getUserSysInfo(string userId, HbGroupInfoCallback callFun) { GetHbGroupInfo("sys_message", callFun); mInterface.GetUserSysInfo(userId); }
        public delegate void HbGroupInfoCallback(bool result, string action, string desc);
        public void GetHbGroupInfo(string action, HbGroupInfoCallback callFun)
        {
            if (!dicFunc.ContainsKey(action))
            {
                dicFunc[action] = new Queue<HbGroupInfoCallback>();
            }
            dicFunc[action].Enqueue(callFun);
        }
        public void GetHbGroupInfoCallBack(string result)
        {
            Wb.CoreManager.Instance.Log("HbGroup", "result = " + result);

            if (dicFunc.Count == 0) return;
            string[] paramList = result.Split(new char[]{'#'}, 3);
            string status = paramList[0];
            string action = paramList[1];
            string desc = paramList[2];
            bool isSuccess = false;
            if (status.Equals("0"))
            {
                isSuccess = true;
            }

            if (dicFunc.ContainsKey(action))
            {
                var cb = dicFunc[action].Dequeue();
                if (cb != null)
                {
                    cb(isSuccess, action, desc);
                }
            }
        }
    }
}
