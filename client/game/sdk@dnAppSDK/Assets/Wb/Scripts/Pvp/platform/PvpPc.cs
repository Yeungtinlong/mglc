

using UnityEngine;

namespace Wb
{
    internal class PvpPc : PvpBase
    {
        public override void init() { }
        /**
        * 对战模块登陆
        * @param openId
        * @param nickName
        * @param head
        */
        public override void pvpLogin(string openId, string nickName, string head) { }

        /**
         *  对战模块开始游戏
         * @param matchId
         */
        public override void pvpGameStart(string matchId) { }

        /**
         * 对战模块领取奖励
         * @param transId
         */
        public override void pvpReceiveAward(string transId) { }

        /**
         * 对战模块提现
         * @param awardId
         */
        public override void pvpWithDraw(string awardId) { }

        /**
         * 对战模块广告上报
         * @param ecpm
         */
        public override void pvpAdReport(int ecpm) { }

        /**
         * 对战模块提现记录
         * @param page
         * @param offset
         */
        public override void pvpWithDrawList(int page, int offset) { }

        /**
         * 对战模块绑定微信
         * @param openid
         * @param nickName
         * @param head
         */
        public override void pvpBindWX(string openid, string nickName, string head) { }

        /**
         * 对战模块门票上报
         * @param ticketNum
         * @param type
         */
        public override void pvpTicketReport(int ticketNum, int type) { }
    }
}
