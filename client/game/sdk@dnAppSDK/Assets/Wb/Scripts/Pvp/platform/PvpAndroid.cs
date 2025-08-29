using System.Collections.Generic;
using UnityEngine;

namespace Wb
{
    internal class PvpAndroid : PvpBase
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
            AndroidBridge.Instance.CallFun("pvpLogin", openId, nickName, head);
        }

        /**
         *  对战模块开始游戏
         * @param matchId
         */
        public override void pvpGameStart(string matchId) 
        { 
            AndroidBridge.Instance.CallFun("pvpGameStart", matchId);
        }

        /**
         * 对战模块领取奖励
         * @param transId
         */
        public override void pvpReceiveAward(string transId) 
        { 
            AndroidBridge.Instance.CallFun("pvpReceiveAward", transId);
        }

        /**
         * 对战模块提现
         * @param awardId
         */
        public override void pvpWithDraw(string awardId) 
        { 
            AndroidBridge.Instance.CallFun("pvpWithDraw", awardId);
        }

        /**
         * 对战模块广告上报
         * @param ecpm
         */
        public override void pvpAdReport(int ecpm) 
        { 
            AndroidBridge.Instance.CallFun("pvpAdReport", ecpm);
        }

        /**
         * 对战模块提现记录
         * @param page
         * @param offset
         */
        public override void pvpWithDrawList(int page, int offset) 
        { 
            AndroidBridge.Instance.CallFun("pvpWithDrawList", page, offset);
        }

        /**
         * 对战模块绑定微信
         * @param openid
         * @param nickName
         * @param head
         */
        public override void pvpBindWX(string openid, string nickName, string head) 
        { 
            AndroidBridge.Instance.CallFun("pvpBindWX", openid, nickName, head);
        }

        /**
         * 对战模块门票上报
         * @param ticketNum
         * @param type
         */
        public override void pvpTicketReport(int ticketNum, int type) 
        { 
            AndroidBridge.Instance.CallFun("pvpTicketReport", ticketNum, type);
        }
    }
}