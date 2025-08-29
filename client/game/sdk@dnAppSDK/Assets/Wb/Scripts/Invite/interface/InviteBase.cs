namespace Wb
{
    using System;
    using System.Collections;
    using System.Collections.Generic;
    using System.Text;
    using UnityEngine;
    using UnityEngine.Events;
    // 好友邀请
    abstract public class InviteBase
    {
        public virtual void init() { }
        /**
        * 好友邀请链接/图片接口
        */
        public virtual void InviteShare() { }

        /**
         * 好友邀请下载地址访问上报接口
         */
        public virtual void InviteVisit() { }

        /**
         * 好友邀请模块登陆接口
         */
        public virtual void InviteLogin() { }

        /**
         * 好友邀请面板信息获取接口
         */
        public virtual void GetInviteInfo() { }

        /**
         * 好友邀请收益记录
         */
        public virtual void GetInviteDevoteList(int page, int offset) { }

        /**
         * 好友邀请提现记录
         */
        public virtual void GetInviteDrawList(int page, int offset) { }

        /**
         * 好友邀请收益上报
         */
        public virtual void InviteADReport(int ecpm) { }

        /**
         * 好友邀请微信绑定接口
         */
        public virtual void InviteBindWX(string openid, string accessToken, string nickName, string head) { }

        /**
         * 好友邀请提现接口
         */
        public virtual void InviteWithDraw(int drawType, float amount) { }

        /**
        * 好友邀请排行榜获取接口
        */
        public virtual void InviteGetRankInfo() { }

        /**
         * 好友邀请闯关数上报
         */
        public virtual void InvitePassReport(int level) { }
    }
}