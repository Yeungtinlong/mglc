using System;
using System.Collections.Generic;

namespace ByteDance.Union
{
    /// <summary>
    /// 抽象AppLog内容.
    /// </summary>
    public abstract class LGAbsApplog : IDisposable
    {
#if UNITY_ANDROID
        /// <summary>
        /// 强制将内存的事件存储到DB中，同步执行
        /// 当发生crash时，请调用此接口.iOS调用无效
        /// </summary>
        public abstract void Android_Flush();
#endif

#if UNITY_IOS
        /// <summary>
        /// Clear the UserUniqueID info.
        /// 清理用户id，登出 logout
        /// Data change callback.
        /// </summary>
        public abstract void iOS_ClearUserUniqueID();

        /// <summary>
        /// 获取版本信息
        /// </summary>
        /// <returns>Gets the ab srv version.</returns>
        public abstract string iOS_GetAbSrvVersion();

        /// <summary>
        /// 设置自定义的版本信息
        /// 设置一次即可，内部会存储。
        /// Sets the ab srv version.
        /// </summary>
        /// <param name="version">Version.</param>
        public abstract void iOS_SetAbSrvVersion(string version);
#endif

        /// <summary>
        /// 设置当前用户的唯一id；
        /// 设置一次即可，内部会存储。
        /// 每个事件，都会以'user_id'为键带上这个字段
        /// 如果未设置，事件中的'user_id'为did
        /// Sets the user unique identifier.
        /// </summary>
        /// <param name="id"> 当前用户的唯一idIdentifier.</param>
        public abstract void SetUserUniqueID(string id);

        /// <summary>
        /// 添加自定义上报信息；
        /// 设置一次即可，内部会存储。
        /// 最终会以json格式放到AppLog的custom字段中。
        /// Sets the header info.
        /// </summary>
        /// <param name="custom">Custom 用户设置的上报信. </param>
        public abstract void SetHeaderInfo(Dictionary<string, object> custom);

        /// <summary>
        /// 获取AB测试的配置
        /// Gets the ab config.
        /// </summary>
        /// <returns>The ab config.</returns>
        /// <param name="key">Key.</param>
        /// <param name="defaultValue">Default value.</param>
        public abstract string GetAbConfig(string key, string defaultValue);

        /// <summary>
        /// 上报v3事件。
        /// Ons the event v3.
        /// </summary>
        /// <param name="label">Label. 事件名，应用内需唯一 .</param>
        /// <param name="paramJson">Parameter. 事件参数 json .</param>
        public abstract void OnEventV3(string label, string paramJson);

        /// <summary>
        /// 返回后台生成的did，如果没有，返回""
        /// Gets the did.
        /// </summary>
        /// <returns>The did.</returns>
        public abstract string GetDid();

        /// <summary>
        /// 返回客户端生成的udid，如果没有，返回""
        /// global版本可能为空
        /// Gets the udid.
        /// </summary>
        /// <returns>The udid.</returns>
        public abstract string GetUdid();

        /// <summary>
        /// 返回iid，如果没有，返回""
        /// Gets the iid.
        /// </summary>
        /// <returns>The iid.</returns>
        public abstract string GetIid();

        /// <summary>
        /// 返回ssid，如果没有，返回""
        /// Gets the ssid.
        /// </summary>
        /// <returns>The ssid.</returns>
        public abstract string GetSsid();

        /// <summary>
        /// UserUniqueId(user_id)，如果没有，返回""
        /// Gets the user unique identifier.
        /// </summary>
        /// <returns>The user unique identifier.</returns>
        public abstract string GetUserUniqueID();

        /// <summary>
        /// clientUdid，如果没有，返回""
        /// Gets the client udid.
        /// </summary>
        /// <returns>The client udid.</returns>
        public abstract string GetClientUdid();

        /// <summary>
        /// openUdid，如果没有，返回""
        /// Gets the open udid.
        /// </summary>
        /// <returns>The open udid.</returns>
        public abstract string GetOpenUdid();
        
        /// <summary>
        /// 设置通用header
        /// </summary>
        /// <param name="key"></param>
        /// <param name="value"></param>
        public abstract void SetCommonHeader(string key, string value);

        /// <summary>
        /// 移除通用header
        /// </summary>
        /// <param name="key"></param>
        public abstract void RemoveCommonHeader(string key);

        /// <summary>
        /// 设置游戏公参，市场渠道，泛指：安卓买量过程中打N个包分别投放，ios只有一个包
        /// </summary>
        /// <param name="value"></param>
        public abstract void SetChannel(string value);
        
        /// <summary>
        /// 设置游戏公参，区id，泛指：西瓜区，今日头条区，抖音区等。非必须
        /// </summary>
        /// <param name="value"></param>
        public abstract void SetZoneID(string value);

        /// <summary>
        /// 设置游戏公参，服务器id，泛指：需要分服游戏产品，如果用户均在同一个服务器，非必须
        /// </summary>
        /// <param name="value"></param>
        public abstract void SetServerID(string value);
        
        /// <summary>
        /// 设置游戏公参，账号id，泛指：sdk分配的用户id，一个用户id可玩多个游戏，相当于ohayoo通行证账号，接登录sdk打，非必须
        /// </summary>
        /// <param name="value"></param>
        public abstract void SetSdkOpenId(string value);

        /// <summary>
        /// 设置游戏公参，用户类型，泛指：正式服用户该参数打0，测试服用户该参数打1，主因测试服调资源会扰乱正常数据流
        /// </summary>
        /// <param name="value"></param>
        public abstract void SetUserType(string value);
        
        /// <summary>
        /// 设置游戏公参，角色id，泛指：产品内涉及可创建多个角色，比如魔兽世界内术士、法师等。单角色该id唯一，非必须
        /// </summary>
        /// <param name="value"></param>
        public abstract void SetRoleID(string value);

        /// <summary>
        /// 设置游戏公参，用户等级，泛指：游戏内主账号或角色id，无等级体系可通过用户的最高关卡id进行替代
        /// </summary>
        /// <param name="value"></param>
        public abstract void SetUserLevel(string value);
        
        /// <summary>
        /// 将Dispose变为必须要被实现的方法，各个平台都要实现此方法去释放资源，避免内存泄漏.
        /// </summary>
        public abstract void Dispose();
    }
}