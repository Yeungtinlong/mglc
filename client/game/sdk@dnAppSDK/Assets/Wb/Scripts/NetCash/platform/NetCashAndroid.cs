using System.Collections.Generic;
using UnityEngine;

namespace Wb
{
    internal class NetCashAndroid : NetCashBase
    {
        public override void init() { }
        public override void NetCashLogin()
        {
            AndroidBridge.Instance.CallFun("netCashLogin");
        }

        public override void NetCashGetUserInfo(string userId, string apiToken)
        {
            AndroidBridge.Instance.CallFun("netCashGetUserInfo", userId, apiToken);
        }

        public override void NetCashEnterWallet()
        {
            AndroidBridge.Instance.CallFun("netCashEnterWallet");
        }

        public override void NetCashBindWX(string openId, string accessToken, string nickName, string head)
        {
            AndroidBridge.Instance.CallFun("netCashBindWX", openId, accessToken, nickName, head);
        }

        public override void NetCashBindAL(string openId)
        {
            AndroidBridge.Instance.CallFun("netCashBindAL", openId);
        }

        public override void NetCashQuickAward(int ecpm, string scene, int isVideo)
        {
            AndroidBridge.Instance.CallFun("netCashQuickAward", ecpm, scene, isVideo);
        }

        public override void NetCashWithdraw(int drawType, float amount)
        {
            AndroidBridge.Instance.CallFun("netCashWithdraw", drawType, amount);
        }

        public override void NetCashLimitWithdraw(int drawType, float amount)
        {
            AndroidBridge.Instance.CallFun("netCashLimitWithdraw", drawType, amount);
        }

        public override void NetCashCustomWithdraw(string userType, float amount) 
        { 
            AndroidBridge.Instance.CallFun("netCashCustomWithDraw", userType, amount);   
        }

        public override void NetCashWithdraw(string userType, int drawType, float amount)
        {
            AndroidBridge.Instance.CallFun("netCashWithdraw", userType, drawType, amount);
        }

        public override void NetCashLimitWithdraw(string userType, int drawType, float amount)
        {
            AndroidBridge.Instance.CallFun("netCashLimitWithdraw", userType, drawType, amount);
        }

        public override void NetCashWXLogin(string openid, string accessToken, string nickName, string head) 
        { 
            AndroidBridge.Instance.CallFun("netCashWXLogin", openid, accessToken, nickName, head);
        }

        public override void NetCashGetPigglyInfo() 
        { 
            AndroidBridge.Instance.CallFun("netCashGetPigglyInfo");
        }

        public override void NetCashGetPiggly() 
        { 
            AndroidBridge.Instance.CallFun("netCashGetPiggly");
        }

        // 获取累计条件次数
        public override void NetCashRecordRequire(string requireType) 
        {
            AndroidBridge.Instance.CallFun("netCashGetRecordRequire", requireType);
        }
        // 真实领红包 下发提现条件金额配置
        public override void NetCashWithDrawConfig() 
        {
            AndroidBridge.Instance.CallFun("netCashGetWithDrawConfig");
        }
        // 真实领红包 条件提现操作
        public override void NetCashRequireWithDraw(string drawId, string userType, float amount) 
        {
            AndroidBridge.Instance.CallFun("netCashGetRequireWithDraw", drawId, userType, amount);
        }
        // 真实领红包 条件提现操作-合作方的api支付
        public override void NetCashNewWithDraw(string drawId, string userType, float amount) 
        { 
            AndroidBridge.Instance.CallFun("netCashGetNewWithDraw", drawId, userType, amount);
        }

        /// <summary>
        /// 查询金币
        /// </summary>
        public override void NetCashGetCoins() 
        { 
            AndroidBridge.Instance.CallFun("netCashGetCoins");
        }

        /// <summary>
        /// 奖励金币
        /// </summary>
        /// <param name="ecpm"></param>
        public override void NetCashAwardCoins(int ecpm) 
        { 
            AndroidBridge.Instance.CallFun("netCashAwardCoins", ecpm);
        }

        /// <summary>
        /// 金币提现
        /// </summary>
        /// <param name="userType"></param>
        /// <param name="drawType"></param>
        /// <param name="amount"></param>
        public override void NetCashWithDrawCoins(string userType, int drawType, float amount) 
        { 
            AndroidBridge.Instance.CallFun("netCashWithDrawCoins", userType, drawType, amount);
        }
    }
}