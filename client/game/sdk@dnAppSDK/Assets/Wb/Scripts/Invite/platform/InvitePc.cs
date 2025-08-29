

using UnityEngine;

namespace Wb
{
    internal class InvitePc : InviteBase
    {
        public override void init() 
        {

        }
       /**
        * 好友邀请链接/图片接口
        */
        public override void InviteShare()
        {
        
        }

        /**
         * 好友邀请下载地址访问上报接口
         */
        public override void InviteVisit()
        {
            
        }

        /**
         * 好友邀请模块登陆接口
         */
        public override void InviteLogin()
        {
        }

        /**
         * 好友邀请面板信息获取接口
         */
        public override void GetInviteInfo()
        {
        }

        /**
         * 好友邀请收益记录
         */
        public override void GetInviteDevoteList(int page, int offset)
        {
        }

        /**
         * 好友邀请提现记录
         */
        public override void GetInviteDrawList(int page, int offset)
        {
        }

        /**
         * 好友邀请收益上报
         */
        public override void InviteADReport(int ecpm)
        {
        }

        /**
         * 好友邀请微信绑定接口
         */
        public override void InviteBindWX(string openid, string accessToken, string nickName, string head)
        {
        }

        /**
         * 好友邀请提现接口
         */
        public override void InviteWithDraw(int drawType, float amount)
        {
        }

        /**
        * 好友邀请排行榜获取接口
        */
        public override void InviteGetRankInfo() 
        { 
        }

        /**
         * 好友邀请闯关数上报
         */
        public override void InvitePassReport(int level) 
        { 
        }
    }
}
