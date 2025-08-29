
using System.Collections;
using System.Collections.Generic;
using UnityEngine.Events;
using UnityEngine;

namespace Wb
{
#if UNITY_IOS
    internal class PvpIos : PvpBase
    {
        public override void init() { }

        /**
        * 对战模块登陆
        * @param openId
        * @param nickName
        * @param head
        */
        public override void pvpLogin(string openId, string nickName, string head) 
        { 
            IosBridge.PvpLogin(openId, nickName, head);
        }

        /**
         *  对战模块开始游戏
         * @param matchId
         */
        public override void pvpGameStart(string matchId) 
        { 
            IosBridge.PvpGameStart(matchId);
        }

        /**
         * 对战模块领取奖励
         * @param transId
         */
        public override void pvpReceiveAward(string transId) 
        { 
            IosBridge.PvpReceiveAward(transId);
        }

        /**
         * 对战模块提现
         * @param awardId
         */
        public override void pvpWithDraw(string awardId) 
        { 
            IosBridge.PvpWithDraw(awardId);
        }

        /**
         * 对战模块广告上报
         * @param ecpm
         */
        public override void pvpAdReport(int ecpm) 
        { 
            IosBridge.PvpAdReport(ecpm);
        }

        /**
         * 对战模块提现记录
         * @param page
         * @param offset
         */
        public override void pvpWithDrawList(int page, int offset) 
        { 
            IosBridge.PvpWithDrawList(page, offset);
        }

        /**
         * 对战模块绑定微信
         * @param openid
         * @param nickName
         * @param head
         */
        public override void pvpBindWX(string openid, string nickName, string head) 
        { 
            IosBridge.PvpBindWX(openid, nickName, head);
        }

        /**
         * 对战模块门票上报
         * @param ticketNum
         * @param type
         */
        public override void pvpTicketReport(int ticketNum, int type) 
        { 
            IosBridge.PvpTicketReport(ticketNum, type);
        }
    }
    
#endif
}