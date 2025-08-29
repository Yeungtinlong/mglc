
using System;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.Events;

namespace Wb
{
    public class InviteManager : Extend.MonoSingleton<InviteManager, InviteBase>, Extend.SingletonInterface<InviteManager>
    {
        public void init()
        {
            if (mInterface == null)
            {
#if UNITY_ANDROID
                mInterface = new InviteAndroid();
#elif UNITY_IOS
                mInterface = new InviteIos();
#else
                mInterface = new InvitePc();
#endif
                // mInterface.init();
            }
        }
        private Dictionary<string, Queue<InviteInfoCallback>> dicFunc = new Dictionary<string, Queue<InviteInfoCallback>>();
        /// <summary>
        /// 获取分享链接
        /// </summary>
        /// <param name="callFun">回调</param>
        public void InviteShare(InviteInfoCallback callFun) { SetInviteInfoCallBack("share", callFun); mInterface.InviteShare(); }
        /// <summary>
        /// 邀请
        /// </summary>
        /// <param name="callFun">回调</param>
        public void InviteVisit(InviteInfoCallback callFun) { SetInviteInfoCallBack("visit", callFun); mInterface.InviteVisit(); }
        /// <summary>
        /// 登录
        /// </summary>
        /// <param name="callFun">回调</param>
        public void InviteLogin(InviteInfoCallback callFun) { SetInviteInfoCallBack("login", callFun); mInterface.InviteLogin(); }
        /// <summary>
        /// 获取面板信息
        /// </summary>
        /// <param name="callFun">回调</param>
        public void GetInviteInfo(InviteInfoCallback callFun) {SetInviteInfoCallBack("info", callFun); mInterface.GetInviteInfo(); }
        /// <summary>
        /// 获取收益记录
        /// </summary>
        /// <param name="page">page</param>
        /// <param name="offset">offset</param>
        /// <param name="callFun">回调</param>
        public void GetInviteDevoteList(int page, int offset, InviteInfoCallback callFun) { SetInviteInfoCallBack("devoteList", callFun); mInterface.GetInviteDevoteList(page, offset); }
        /// <summary>
        /// 获取提现记录
        /// </summary>
        /// <param name="page">page</param>
        /// <param name="offset">offset</param>
        /// <param name="callFun">回调</param>
        public void GetInviteDrawList(int page, int offset, InviteInfoCallback callFun) { SetInviteInfoCallBack("withdrawList", callFun); mInterface.GetInviteDrawList(page, offset); }
        /// <summary>
        /// 收益上报
        /// </summary>
        /// <param name="ecpm">当前用户ecpm</param>
        /// <param name="callFun">回调</param>
        public void InviteADReport(int ecpm, InviteInfoCallback callFun) { SetInviteInfoCallBack("adReport", callFun); mInterface.InviteADReport(ecpm); }
        /// <summary>
        /// 微信绑定
        /// 使用社交能力接口，登录微信获取微信参数进行绑定
        /// </summary>
        /// <param name="openId">openId</param>
        /// <param name="accessToken">accessToken</param>
        /// <param name="nickName">nickName</param>
        /// <param name="head">head</param>
        /// <param name="callFun">回调</param>
        public void InviteBindWX(string openId, string accessToken, string nickName, string head, InviteInfoCallback callFun) { SetInviteInfoCallBack("bindwx", callFun); mInterface.InviteBindWX(openId, accessToken, nickName, head); }
        /// <summary>
        /// 提现
        /// </summary>
        /// <param name="drawType">提现类型 1微信 其他未定</param>
        /// <param name="amount">提现金额</param>
        /// <param name="callFun">回调</param>
        public void InviteWithDraw(int drawType, float amount, InviteInfoCallback callFun) { SetInviteInfoCallBack("withdraw", callFun); mInterface.InviteWithDraw(drawType, amount); }
        /// <summary>
        /// 排行榜获取
        /// </summary>
        /// <param name="callFun">回调</param>
        public void InviteGetRankInfo(InviteInfoCallback callFun) { SetInviteInfoCallBack("rank", callFun); mInterface.InviteGetRankInfo(); }
        /// <summary>
        /// 闯关数上报
        /// </summary>
        /// <param name="level">关卡数</param>
        /// <param name="callFun">回调</param>
        public void InvitePassReport(int level, InviteInfoCallback callFun) { SetInviteInfoCallBack("passReport", callFun); mInterface.InvitePassReport(level); }
        public delegate void InviteInfoCallback(bool result, string action, string desc);
        public void SetInviteInfoCallBack(string action, InviteInfoCallback callFun)
        {
            if (!dicFunc.ContainsKey(action))
            {
                dicFunc[action] = new Queue<InviteInfoCallback>();
            }
            dicFunc[action].Enqueue(callFun);
        }
        public void GetInviteInfoCallBack(string result)
        {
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
