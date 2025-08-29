
using System.Collections;
using System.Collections.Generic;
using UnityEngine.Events;
using UnityEngine;

namespace Wb
{
#if UNITY_IOS
    internal class NetCashIos : NetCashBase
    {
        public override void init() 
        { 

        }

        public override void NetCashLogin()
        {
            IosBridge.NetCashLogin();
        }

        public override void NetCashGetUserInfo(string userId, string apiToken)
        {
            IosBridge.NetCashGetUserInfo(userId, apiToken);    
        }

        public override void NetCashEnterWallet()
        {
            IosBridge.NetCashEnterWallet();            
        }

        public override void NetCashBindWX(string openId, string accessToken, string nickName, string head)
        {
            IosBridge.NetCashBindWX(openId, accessToken, nickName, head);            
        }
        
        public override void NetCashBindAL(string openId)
        {

        }

        public override void NetCashQuickAward(int ecpm, string scene, int isVideo)
        {
            IosBridge.NetCashQuickAward(ecpm, scene, isVideo);            
        }

        public override void NetCashWithdraw(int drawType, float amount)
        {
            IosBridge.NetCashWithdraw(drawType, amount);            
        }

        public override void NetCashLimitWithdraw(int drawType, float amount)
        {
            IosBridge.NetCashLimitWithdraw(drawType, amount);       
        }

        public override void NetCashCustomWithdraw(string userType, float amount) 
        { 
            // IosBridge.NetCashCustomWithdraw(userType, amount);      
        }

        public override void NetCashWithdraw(string userType, int drawType, float amount)
        {
            // IosBridge.NetCashWithdraw(userType, drawType, amount);      
        }

        public override void NetCashLimitWithdraw(string userType, int drawType, float amount)
        {
            // IosBridge.NetCashLimitWithdraw(userType, drawType, amount);      
        }

        public override void NetCashWXLogin(string openid, string accessToken, string nickName, string head) 
        { 
            IosBridge.NetCashWXLogin(openid, accessToken, nickName, head);            
        }

        public override void NetCashGetPigglyInfo() 
        { 
            IosBridge.NetCashGetPigglyInfo();            
        }

        public override void NetCashGetPiggly() 
        { 
            IosBridge.NetCashGetPiggly();            
        }

        public override void NetCashRecordRequire(string requireType) 
        {
            IosBridge.NetCashRecordRequire(requireType);            
        }

        public override void NetCashWithDrawConfig() 
        {
            IosBridge.NetCashWithDrawConfig();            
        }

        public override void NetCashRequireWithDraw(string drawId, string userType, float amount) 
        {
            IosBridge.NetCashRequireWithDraw(drawId, userType, amount);            
        }
        // 真实领红包 条件提现操作-合作方的api支付
        public override void NetCashNewWithDraw(string drawId, string userType, float amount) 
        { 
            IosBridge.NetCashNewWithDraw(drawId, userType, amount); 
        }

        /// <summary>
        /// 查询金币
        /// </summary>
        public override void NetCashGetCoins() 
        { 
            //AndroidBridge.Instance.CallFun("netCashGetCoins");
        }

        /// <summary>
        /// 奖励金币
        /// </summary>
        /// <param name="ecpm"></param>
        public override void NetCashAwardCoins(int ecpm) 
        { 
            //AndroidBridge.Instance.CallFun("netCashAwardCoins", ecpm);
        }

        /// <summary>
        /// 金币提现
        /// </summary>
        /// <param name="userType"></param>
        /// <param name="drawType"></param>
        /// <param name="amount"></param>
        public override void NetCashWithDrawCoins(string userType, int drawType, float amount) 
        { 
            //AndroidBridge.Instance.CallFun("netCashAwardCoins", userType, drawType, amount);
        }
    }
    
#endif
}