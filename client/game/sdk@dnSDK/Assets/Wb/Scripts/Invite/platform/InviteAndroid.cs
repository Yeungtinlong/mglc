using System.Collections.Generic;
using UnityEngine;

namespace Wb
{
    internal class InviteAndroid : InviteBase
    {
        public override void init()
        {
        }
        /**
        * 好友邀请链接/图片接口
        */
        public override void InviteShare()
        {
            AndroidBridge.Instance.CallFun("inviteShare");
        }

        /**
         * 好友邀请下载地址访问上报接口
         */
        public override void InviteVisit()
        {
            AndroidBridge.Instance.CallFun("inviteVisit");
        }

        /**
         * 好友邀请模块登陆接口
         */
        public override void InviteLogin()
        {
            AndroidBridge.Instance.CallFun("inviteLogin");
        }

        /**
         * 好友邀请面板信息获取接口
         */
        public override void GetInviteInfo()
        {
            AndroidBridge.Instance.CallFun("getInviteInfo");
        }

        /**
         * 好友邀请收益记录
         */
        public override void GetInviteDevoteList(int page, int offset)
        {
            AndroidBridge.Instance.CallFun("getInviteDevoteList", page, offset);
        }

        /**
         * 好友邀请提现记录
         */
        public override void GetInviteDrawList(int page, int offset)
        {
            AndroidBridge.Instance.CallFun("getInviteDrawList", page, offset);
        }

        /**
         * 好友邀请收益上报
         */
        public override void InviteADReport(int ecpm)
        {
            AndroidBridge.Instance.CallFun("inviteADReport", ecpm);
        }

        /**
         * 好友邀请微信绑定接口
         */
        public override void InviteBindWX(string openid, string accessToken, string nickName, string head)
        {
            AndroidBridge.Instance.CallFun("inviteBindWX", openid, accessToken, nickName, head);
        }

        /**
         * 好友邀请提现接口
         */
        public override void InviteWithDraw(int drawType, float amount)
        {
            AndroidBridge.Instance.CallFun("inviteWithDraw", drawType, amount);
        }

        /**
        * 好友邀请排行榜获取接口
        */
        public override void InviteGetRankInfo() 
        { 
            AndroidBridge.Instance.CallFun("inviteGetRankInfo");
        }

        /**
         * 好友邀请闯关数上报
         */
        public override void InvitePassReport(int level) 
        { 
            AndroidBridge.Instance.CallFun("invitePassReport", level);
        }
    }
}