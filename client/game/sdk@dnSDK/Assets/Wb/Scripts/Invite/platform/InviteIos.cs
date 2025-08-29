
using System.Collections;
using System.Collections.Generic;
using UnityEngine.Events;
using UnityEngine;

namespace Wb
{
#if UNITY_IOS
    internal class InviteIos : InviteBase
    {
        public override void init()
        {
        }

        /**
        * 好友邀请链接/图片接口
        */
        public override void InviteShare()
        {
            IosBridge.InviteShare();   
        }

        /**
         * 好友邀请下载地址访问上报接口
         */
        public override void InviteVisit()
        {
            IosBridge.InviteVisit();   
        }

        /**
         * 好友邀请模块登陆接口
         */
        public override void InviteLogin()
        {
            IosBridge.InviteLogin();
        }

        /**
         * 好友邀请面板信息获取接口
         */
        public override void GetInviteInfo()
        {
            IosBridge.GetInviteInfo();
        }

        /**
         * 好友邀请收益记录
         */
        public override void GetInviteDevoteList(int page, int offset)
        {
            IosBridge.GetInviteDevoteList(page, offset);
        }

        /**
         * 好友邀请提现记录
         */
        public override void GetInviteDrawList(int page, int offset)
        {
            IosBridge.GetInviteDrawList(page, offset);
        }

        /**
         * 好友邀请收益上报
         */
        public override void InviteADReport(int ecpm)
        {
            IosBridge.InviteADReport(ecpm);
        }

        /**
         * 好友邀请微信绑定接口
         */
        public override void InviteBindWX(string openId, string accessToken, string nickName, string head)
        {
            IosBridge.InviteBindWX(openId, accessToken, nickName, head);
        }

        /**
         * 好友邀请提现接口
         */
        public override void InviteWithDraw(int drawType, float amount)
        {
            IosBridge.InviteWithDraw(drawType, amount);
        }

        /**
        * 好友邀请排行榜获取接口
        */
        public override void InviteGetRankInfo() 
        { 
            IosBridge.InviteGetRankInfo();
        }

        /**
         * 好友邀请闯关数上报
         */
        public override void InvitePassReport(int level) 
        { 
            IosBridge.InvitePassReport(level);
        }
    }
    
#endif
}