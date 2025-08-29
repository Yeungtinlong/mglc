namespace Wb
{
    using System;
    using System.Collections;
    using System.Collections.Generic;
    using System.Text;
    using UnityEngine;
    using UnityEngine.Events;
    // 真实领红包
    abstract public class NetCashBase
    {
        public virtual void init() { }
        // 登录
        public virtual void NetCashLogin() { }   
        // 获取用户信息  
        public virtual void NetCashGetUserInfo(string userId, string apiToken) { }  
        // 获取提现配置
        public virtual void NetCashEnterWallet() { }
        // 绑定微信
        public virtual void NetCashBindWX(string openId, string accesstoken, string nickName, string head) { }
        // 绑定微信
        public virtual void NetCashBindAL(string openId) { }
        // 直接领奖
        public virtual void NetCashQuickAward(int ecpm, string scene, int isVideo) { }
        // 提现
        public virtual void NetCashWithdraw(int drawType, float amount) { }
        public virtual void NetCashLimitWithdraw(int drawType, float amount) { }
        // 自定义提现
        public virtual void NetCashCustomWithdraw(string userType, float amount) { }
        // 提现
        public virtual void NetCashWithdraw(string userType, int drawType, float amount) { }
        public virtual void NetCashLimitWithdraw(string userType, int drawType, float amount) { }
        // 微信登录
        public virtual void NetCashWXLogin(string openid, string accessToken, string nickName, string head) { }
        // 获取存钱罐信息
        public virtual void NetCashGetPigglyInfo() { }
        // 领取存钱罐奖励
        public virtual void NetCashGetPiggly() { }  
        // 获取累计条件次数
        public virtual void NetCashRecordRequire(string requireType) { }
        // 真实领红包 下发提现条件金额配置
        public virtual void NetCashWithDrawConfig() { }
        // 真实领红包 条件提现操作
        public virtual void NetCashRequireWithDraw(string drawId, string userType, float amount) { }
        // 真实领红包 条件提现操作-合作方的api支付
        public virtual void NetCashNewWithDraw(string drawId, string userType, float amount) { }

        /// <summary>
        /// 查询金币
        /// </summary>
        public virtual void NetCashGetCoins() { }

        /// <summary>
        /// 奖励金币
        /// </summary>
        /// <param name="ecpm"></param>
        public virtual void NetCashAwardCoins(int ecpm) { }

        /// <summary>
        /// 金币提现
        /// </summary>
        /// <param name="userType"></param>
        /// <param name="drawType"></param>
        /// <param name="amount"></param>
        public virtual void NetCashWithDrawCoins(string userType, int drawType, float amount) { }
    }
}