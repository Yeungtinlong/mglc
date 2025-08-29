namespace Wb
{
    using System;
    using System.Collections;
    using System.Collections.Generic;
    using System.Text;
    using UnityEngine;
    using UnityEngine.Events;
    // 对战
    abstract public class PvpBase
    {
        public virtual void init() { }
        /**
         * 对战模块登陆
         * @param openId
         * @param nickName
         * @param head
         */
        public virtual void pvpLogin(string openId, string nickName, string head) { }

        /**
         *  对战模块开始游戏
         * @param matchId
         */
        public virtual void pvpGameStart(string matchId) { }

        /**
         * 对战模块领取奖励
         * @param transId
         */
        public virtual void pvpReceiveAward(string transId) { }

        /**
         * 对战模块提现
         * @param awardId
         */
        public virtual void pvpWithDraw(string awardId) { }

        /**
         * 对战模块广告上报
         * @param ecpm
         */
        public virtual void pvpAdReport(int ecpm) { }

        /**
         * 对战模块提现记录
         * @param page
         * @param offset
         */
        public virtual void pvpWithDrawList(int page, int offset) { }

        /**
         * 对战模块绑定微信
         * @param openid
         * @param nickName
         * @param head
         */
        public virtual void pvpBindWX(string openid, string nickName, string head) { }

        /**
         * 对战模块门票上报
         * @param ticketNum
         * @param type
         */
        public virtual void pvpTicketReport(int ticketNum, int type) { }
    }
}