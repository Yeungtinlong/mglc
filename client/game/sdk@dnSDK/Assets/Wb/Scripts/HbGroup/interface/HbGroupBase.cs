namespace Wb
{
    using System;
    using System.Collections;
    using System.Collections.Generic;
    using System.Text;
    using UnityEngine;
    using UnityEngine.Events;
    // 红包群
    abstract public class HbGroupBase
    {
        public virtual void init() { }
        // 获取项目的会话列表
        public virtual void GetChatList() { }
        // 获取微信头像昵称
        public virtual void GetWeChatInfo(int numWX) { }   
        // 下发红包群消息  
        public virtual void GetHbGroupMsg(int queueNum, string sessionId) { }  
        // 获取用户系统消息  
        public virtual void GetUserSysInfo(string userId) { }  
    }
}