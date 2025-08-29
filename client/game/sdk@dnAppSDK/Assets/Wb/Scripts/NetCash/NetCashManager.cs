
using System;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.Events;

namespace Wb
{
    public class NetCashManager : Extend.MonoSingleton<NetCashManager, NetCashBase>, Extend.SingletonInterface<NetCashManager>
    {
        public void init()
        {
            if (mInterface == null)
            {
#if UNITY_ANDROID
                mInterface = new NetCashAndroid();
#elif UNITY_IOS
                mInterface = new NetCashIos();
#else
                mInterface = new NetCashPc();
#endif
                mInterface.init();
            }
        }
        private Dictionary<string, Queue<NetCashInfoCallback>> dicFunc = new Dictionary<string, Queue<NetCashInfoCallback>>();
        /// <summary>
        /// 红包余额提现 登录
        /// </summary>
        /// <param name="callFun">通知回调</param>
        public void NetCashLogin(NetCashInfoCallback callFun)
        {
            GetNetCashInfo("guest_login", callFun); mInterface.NetCashLogin();
        }
        /// <summary>
        /// 红包余额提现 获取用户信息
        /// </summary>
        /// <param name="userId">userId</param>
        /// <param name="apiToken">apiToken</param>
        /// <param name="callFun">通知回调</param>
        public void NetCashGetUserInfo(string userId, string apiToken, NetCashInfoCallback callFun) 
        { 
            GetNetCashInfo("get_user", callFun); 
            mInterface.NetCashGetUserInfo(userId, apiToken); 
        }
        /// <summary>
        /// 红包余额提现 获取提现配置
        /// </summary>
        /// <param name="callFun">通知回调</param>
        public void NetCashEnterWallet(NetCashInfoCallback callFun) 
        { 
            GetNetCashInfo("wallet", callFun); 
            mInterface.NetCashEnterWallet(); 
        }

        /// <summary>
        /// 红包余额提现 绑定微信或支付宝
        /// </summary>
        /// <param name="openId">微信或支付宝参数</param>
        /// <param name="accessToken">微信参数</param>
        /// <param name="callFun">通知回调</param>
        /// <param name="nickName">微信参数</param>
        /// <param name="head">微信参数</param>
        public void NetCashBind(string openId, string accessToken, NetCashInfoCallback callFun, string nickName = null, string head = null) 
        {
            if (string.IsNullOrEmpty(nickName) || nickName.Trim().Length == 0 || string.IsNullOrEmpty(head) || head.Trim().Length == 0)
            {   
                // 支付宝绑定
                NetCashBindAL(openId, callFun); 
            } else {
                // 微信绑定
                NetCashBindWX(openId, accessToken, nickName, head, callFun);
            }
        }
        /// <summary>
        /// 红包余额提现 绑定微信
        /// </summary>
        /// <param name="openId">微信参数</param>
        /// <param name="accessToken">微信参数</param>
        /// <param name="nickName">微信参数</param>
        /// <param name="head">微信参数</param>
        /// <param name="callFun">通知回调</param>
        public void NetCashBindWX(string openId, string accessToken, string nickName, string head, NetCashInfoCallback callFun) 
        { 
            GetNetCashInfo("bind_wx", callFun); 
            mInterface.NetCashBindWX(openId, accessToken, nickName, head); 
        }
        /// <summary>
        /// 红包余额提现 绑定支付宝
        /// </summary>
        /// <param name="openId">支付宝参数</param>
        /// <param name="callFun">通知回调</param>
        public void NetCashBindAL(string openId, NetCashInfoCallback callFun) 
        { 
            GetNetCashInfo("bind_ali", callFun); 
            mInterface.NetCashBindAL(openId); 
        }
        /// <summary>
        /// 红包余额提现 直接领奖
        /// </summary>
        /// <param name="ecpm">ecpm</param>
        /// <param name="scene">场景值</param>
        /// <param name="callFun">通知回调</param>
        [System.Obsolete("此方法已过时，请使用NetCashQuickAward(int ecpm, string scene, int isVideo, NetCashInfoCallback callFun)")]
        public void NetCashQuickAward(int ecpm, string scene, NetCashInfoCallback callFun) 
        { 
            GetNetCashInfo("quick_award_common", callFun); 
            mInterface.NetCashQuickAward(ecpm, scene, 1); 
        }
        /// <summary>
        /// 红包余额提现 直接领奖
        /// </summary>
        /// <param name="ecpm">ecpm</param>
        /// <param name="scene">场景值</param>
        /// <param name="isVideo">广告是否为视频0否1是</param>
        /// <param name="callFun">通知回调</param>
        public void NetCashQuickAward(int ecpm, string scene, int isVideo, NetCashInfoCallback callFun) 
        { 
            GetNetCashInfo("quick_award_common", callFun); 
            mInterface.NetCashQuickAward(ecpm, scene, isVideo); 
        }
        /// <summary>
        /// 红包余额提现 提现接口 判断自然量提现
        /// </summary> 
        /// <param name="drawType">提现类型</param>
        /// <param name="amount">金额</param>
        /// <param name="callFun">通知回调</param>
        /// <param name="userType">wx微信，ali支付宝</param>
        public void NetCashWithdraw(int drawType, float amount, NetCashInfoCallback callFun, string userType = null) 
        { 
            GetNetCashInfo("withdraw", callFun); 
            if (string.IsNullOrEmpty(userType) || userType.Trim().Length == 0)
            {
                mInterface.NetCashWithdraw(drawType, amount); 
            } else {
                mInterface.NetCashWithdraw(userType, drawType, amount); 
            }
        }
        /// <summary>
        /// 红包余额提现 用户第二天才能提现 提现接口
        /// </summary>
        /// <param name="drawType">提现类型</param>
        /// <param name="amount">金额</param>
        /// <param name="callFun">通知回调</param>
        [System.Obsolete("此方法已过时，请使用NetCashWithdraw替代")]
        public void NetCashLimitWithdraw(int drawType, float amount, NetCashInfoCallback callFun, string userType = null) 
        { 
            NetCashWithdraw(drawType, amount, callFun, userType = null);
        }
        /// <summary>
        /// 自定义提现
        /// </summary>
        /// <param name="userType">wx或ali</param>
        /// <param name="amount">提现金额</param>
        public void NetCashCustomWithdraw(string userType, float amount, NetCashInfoCallback callFun) 
        { 
            GetNetCashInfo("custom_withdraw", callFun); 
            mInterface.NetCashCustomWithdraw(userType, amount); 
        }
        /// <summary>
        /// 红包余额提现 微信登录
        /// </summary>
        /// <param name="openid">微信参数</param>
        /// <param name="accessToken">微信参数</param>
        /// <param name="nickName">微信参数</param>
        /// <param name="head">微信参数</param>
        /// <param name="callFun">通知回调</param>
        public void NetCashWXLogin(string openid, string accessToken, string nickName, string head, NetCashInfoCallback callFun) 
        { 
            GetNetCashInfo("wx_login", callFun); 
            mInterface.NetCashWXLogin(openid, accessToken, nickName, head); 
        }
        /// <summary>
        /// 获取存钱罐信息
        /// </summary>
        /// <param name="callFun">通知回调</param>
        public void NetCashGetPigglyInfo(NetCashInfoCallback callFun) 
        { 
            GetNetCashInfo("piggly", callFun); 
            mInterface.NetCashGetPigglyInfo(); 
        }
        /// <summary>
        /// 领取存钱罐奖励
        /// </summary>
        /// <param name="callFun">通知回调</param>
        public void NetCashGetPiggly(NetCashInfoCallback callFun) 
        { 
            GetNetCashInfo("get_piggly", callFun); 
            mInterface.NetCashGetPiggly(); 
        }
        /// <summary>
        /// 条件提现 累计条件次数
        /// </summary>
        /// <param name="requireType"></param>
        /// <param name="callFun">通知回调</param>
        public void NetCashRecordRequire(string requireType, NetCashInfoCallback callFun) 
        { 
            GetNetCashInfo("record_require", callFun); 
            mInterface.NetCashRecordRequire(requireType); 
        }
        /// <summary>
        /// 条件提现 获取提现配置
        /// </summary>
        /// <param name="callFun">通知回调</param>
        public void NetCashWithDrawConfig(NetCashInfoCallback callFun) 
        { 
            GetNetCashInfo("get_withdraw_config", callFun); 
            mInterface.NetCashWithDrawConfig(); 
        }
        /// <summary>
        /// 条件提现 提现 判断自然量提现
        /// </summary>
        /// <param name="drawId">提现id</param>
        /// <param name="userType">用户类型</param>
        /// <param name="amount">金额</param>
        /// <param name="callFun">通知回调</param>
        public void NetCashRequireWithDraw(string drawId, string userType, float amount, NetCashInfoCallback callFun) 
        { 
            GetNetCashInfo("require_withdraw", callFun); 
            mInterface.NetCashRequireWithDraw(drawId, userType, amount); 
        }
        /// <summary>
        /// 条件提现 提现 判断自然量提现
        /// </summary>
        /// <param name="drawId">提现id</param>
        /// <param name="userType">用户类型</param>
        /// <param name="amount">金额</param>
        /// <param name="callFun">通知回调</param>
        public void NetCashNewWithDraw(string drawId, string userType, float amount, NetCashInfoCallback callFun) 
        { 
            GetNetCashInfo("require_withdraw", callFun); 
            mInterface.NetCashRequireWithDraw(drawId, userType, amount); 
        }

        /// <summary>
        /// 查询当前用户金币数
        /// </summary>
        public void NetCashGetCoins(NetCashInfoCallback callFun) 
        { 
            GetNetCashInfo("get_coins", callFun); 
            mInterface.NetCashGetCoins(); 
        }

        /// <summary>
        /// 获取金币的接口
        /// </summary>
        /// <param name="ecpm"></param>
        public void NetCashAwardCoins(int ecpm, NetCashInfoCallback callFun) 
        { 
            GetNetCashInfo("award_coins", callFun); 
            mInterface.NetCashAwardCoins(ecpm); 
        }

        /// <summary>
        /// 金币提现
        /// </summary>
        /// <param name="userType"></param>
        /// <param name="drawType"></param>
        /// <param name="amount"></param>
        public void NetCashWithDrawCoins(string userType, int drawType, float amount, NetCashInfoCallback callFun) 
        { 
            GetNetCashInfo("coins_withdraw", callFun); 
            mInterface.NetCashWithDrawCoins(userType, drawType, amount); 
        }

        public delegate void NetCashInfoCallback(bool result, string action, string desc);
        /// <summary>
        /// 设置回调
        /// </summary>
        /// <param name="action">协议id</param>
        /// <param name="callFun">通知回调</param>
        public void GetNetCashInfo(string action, NetCashInfoCallback callFun)
        {
            if (!dicFunc.ContainsKey(action))
            {
                dicFunc[action] = new Queue<NetCashInfoCallback>();
            }
            dicFunc[action].Enqueue(callFun);
        }
        /// <summary>
        /// java调用，不要修改函数名称
        /// </summary>
        /// <param name="result">以#分割的返回内容</param>
        public void GetNetCashInfoCallBack(string result)
        {
            Wb.CoreManager.Instance.Log("NetCash", "result = " + result);
            if (dicFunc.Count == 0) return;
            string[] paramList = result.Split(new char[] { '#' }, 3);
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
