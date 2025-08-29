
using System;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.Events;

namespace Wb
{
    public class PvpManager : Extend.MonoSingleton<PvpManager, PvpBase>, Extend.SingletonInterface<PvpManager>
    {
        public void init()
        {
            if (mInterface == null)
            {
#if UNITY_ANDROID
                mInterface = new PvpAndroid();
#elif UNITY_IOS
                mInterface = new PvpIos();
#else
                mInterface = new PvpPc();
#endif
                mInterface.init();
            }
        }
        private Dictionary<string, Queue<PvpInfoCallback>> dicFunc = new Dictionary<string, Queue<PvpInfoCallback>>();
        /// <summary>
        /// 游客登陆
        /// </summary>
        /// <param name="callFun">通知回调</param>
        public void PvpLogin(PvpInfoCallback callFun) { GetPvpInfo("login", callFun); mInterface.pvpLogin("", "", ""); }

        /// <summary>
        /// 微信登录
        /// </summary>
        /// <param name="openId">微信参数</param>
        /// <param name="nickName">微信参数</param>
        /// <param name="head">微信参数</param>
        /// <param name="callFun">通知回调</param>
        public void PvpWXLogin(string openId, string nickName, string head, PvpInfoCallback callFun) { GetPvpInfo("login", callFun); mInterface.pvpLogin(openId, nickName, head); }
        
        /// <summary>
        /// 开始游戏
        /// </summary>
        /// <param name="matchId">匹配id</param>
        /// <param name="callFun">通知回调</param>
        public void PvpGameStart(string matchId, PvpInfoCallback callFun) { GetPvpInfo("start", callFun); mInterface.pvpGameStart(matchId); }

        /// <summary>
        /// 领取奖励
        /// </summary>
        /// <param name="transId">奖励id</param>
        /// <param name="callFun">通知回调</param>
        public void PvpReceiveAward(string transId, PvpInfoCallback callFun) { GetPvpInfo("receiveAward", callFun); mInterface.pvpReceiveAward(transId); }

        /// <summary>
        /// 提现
        /// </summary>
        /// <param name="awardId">提现id</param>
        /// <param name="callFun">通知回调</param>
        public void PvpWithDraw(string awardId, PvpInfoCallback callFun) { GetPvpInfo("withdraw", callFun); mInterface.pvpWithDraw(awardId); }

        /// <summary>
        /// 广告上报
        /// </summary>
        /// <param name="ecpm">ecpm</param>
        /// <param name="callFun">通知回调</param>
        public void PvpAdReport(int ecpm, PvpInfoCallback callFun) { GetPvpInfo("adReport", callFun); mInterface.pvpAdReport(ecpm); }

        /// <summary>
        /// 提现记录
        /// </summary>
        /// <param name="page">页码</param>
        /// <param name="offset">每页数量</param>
        /// <param name="callFun">通知回调</param>
        public void PvpWithDrawList(int page, int offset, PvpInfoCallback callFun) { GetPvpInfo("withdrawList", callFun); mInterface.pvpWithDrawList(page, offset); }

        /// <summary>
        /// 绑定微信
        /// </summary>
        /// <param name="openid">微信参数</param>
        /// <param name="nickName">微信参数</param>
        /// <param name="head">微信参数</param>
        /// <param name="callFun">通知回调</param>
        public void PvpBindWX(string openid, string nickName, string head, PvpInfoCallback callFun) { GetPvpInfo("bindwx", callFun); mInterface.pvpBindWX(openid, nickName, head); }
       
       /// <summary>
       /// 门票上报
       /// </summary>
       /// <param name="ticketNum">门票数量</param>
       /// <param name="type">上报类型</param>
       /// <param name="callFun">通知回调</param>
        public void PvpTicketReport(int ticketNum, int type, PvpInfoCallback callFun) { GetPvpInfo("ticketReport", callFun); mInterface.pvpTicketReport(ticketNum, type); }
        public delegate void PvpInfoCallback(bool result, string action, string desc);
        public void GetPvpInfo(string action, PvpInfoCallback callFun)
        {
            if (!dicFunc.ContainsKey(action))
            {
                dicFunc[action] = new Queue<PvpInfoCallback>();
            }
            dicFunc[action].Enqueue(callFun);
        }
        public void GetPvpInfoCallBack(string result)
        {
            Wb.CoreManager.Instance.Log("Pvp", "result = " + result);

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
