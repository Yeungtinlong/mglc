using System;
using System.Collections.Generic;

namespace ByteDance.Union
{
    /// <summary>
    /// appLog相关事件上报.
    /// </summary>
    public class LGAppLogService : Singeton<LGAppLogService>
    {
        private LGAbsApplog _lgAbsApplog;

        public LGAppLogService()
        {
#if UNITY_EDITOR
            this._lgAbsApplog = new LGEditorAppLog();
#elif UNITY_ANDROID
            _lgAbsApplog = new LGAndroidAppLog();
#elif UNITY_IOS
            _lgAbsApplog = new LGEditorAppLog();
#endif
        }

#if UNITY_ANDROID
        /// <summary>
        /// 强制将内存的事件存储到DB中，同步执行
        /// 当发生crash时，请调用此接口.iOS调用无效
        /// </summary>
        public void Android_Flush()
        {
            if (this._lgAbsApplog != null)
            {
                this._lgAbsApplog.Android_Flush();
            }
            else
            {
                throw new NotImplementedException();
            }
        }
#endif

#if UNITY_IOS
       /// <summary>
        /// Clear the UserUniqueID info.
        /// 清理用户id，登出 logout
        /// Data change callback.
        /// </summary>
        public void iOS_ClearUserUniqueID()
        {
            if (this._lgAbsApplog != null)
            {
                this._lgAbsApplog.iOS_ClearUserUniqueID();
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        /// <summary>
        /// 获取版本信息
        /// </summary>
        /// <returns>Gets the ab srv version.</returns>
        public string iOS_GetAbSrvVersion()
        {
            if (this._lgAbsApplog != null)
            {
                return this._lgAbsApplog.iOS_GetAbSrvVersion();
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        /// <summary>
        /// 设置自定义的版本信息
        /// 设置一次即可，内部会存储。
        /// Sets the ab srv version.
        /// </summary>
        /// <param name="version">Version.</param>
        public void iOS_SetAbSrvVersion(string version)
        {
            if (this._lgAbsApplog != null)
            {
                 this._lgAbsApplog.iOS_SetAbSrvVersion(version);
            }
            else
            {
                throw new NotImplementedException();
            }
        }
#endif

        /// <summary>
        /// 设置当前用户的唯一id；
        /// 设置一次即可，内部会存储。
        /// 每个事件，都会以'user_id'为键带上这个字段
        /// 如果未设置，事件中的'user_id'为did
        /// Sets the user unique identifier.
        /// </summary>
        /// <param name="id"> 当前用户的唯一idIdentifier.</param>
        public void SetUserUniqueID(string id)
        {
            if (this._lgAbsApplog != null)
            {
                this._lgAbsApplog.SetUserUniqueID(id);
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        /// <summary>
        /// 添加自定义上报信息；
        /// 设置一次即可，内部会存储。
        /// 最终会以json格式放到AppLog的custom字段中。
        /// Sets the header info.
        /// </summary>
        /// <param name="custom">Custom 用户设置的上报信. </param>
        public void SetHeaderInfo(Dictionary<string, object> custom)
        {
            if (this._lgAbsApplog != null)
            {
                this._lgAbsApplog.SetHeaderInfo(custom);
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        /// <summary>
        /// 获取AB测试的配置
        /// Gets the ab config.
        /// </summary>
        /// <returns>The ab config.</returns>
        /// <param name="key">Key.</param>
        /// <param name="defaultValue">Default value.</param>
        public string GetAbConfig(string key, string defaultValue)
        {
            if (this._lgAbsApplog != null)
            {
                return this._lgAbsApplog.GetAbConfig(key, defaultValue);
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        /// <summary>
        /// 上报v3事件。
        /// Ons the event v3.
        /// </summary>
        /// <param name="label">Label. 事件名，应用内需唯一 .</param>
        /// <param name="paramJson">Parameter. 事件参数 json .</param>
        public void OnEventV3(string label, string paramJson)
        {
            if (this._lgAbsApplog != null)
            {
                this._lgAbsApplog.OnEventV3(label, paramJson);
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        /// <summary>
        /// 返回后台生成的did，如果没有，返回""
        /// Gets the did.
        /// </summary>
        /// <returns>The did.</returns>
        public string GetDid()
        {
            if (this._lgAbsApplog != null)
            {
                return this._lgAbsApplog.GetDid();
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        /// <summary>
        /// 返回客户端生成的udid，如果没有，返回""
        /// global版本可能为空
        /// Gets the udid.
        /// </summary>
        /// <returns>The udid.</returns>
        public string GetUdid()
        {
            if (this._lgAbsApplog != null)
            {
                return this._lgAbsApplog.GetUdid();
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        /// <summary>
        /// 返回iid，如果没有，返回""
        /// Gets the iid.
        /// </summary>
        /// <returns>The iid.</returns>
        public string GetIid()
        {
            if (this._lgAbsApplog != null)
            {
                return this._lgAbsApplog.GetIid();
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        /// <summary>
        /// 返回ssid，如果没有，返回""
        /// Gets the ssid.
        /// </summary>
        /// <returns>The ssid.</returns>
        public string GetSsid()
        {
            if (this._lgAbsApplog != null)
            {
                return this._lgAbsApplog.GetSsid();
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        /// <summary>
        /// UserUniqueId(user_id)，如果没有，返回""
        /// Gets the user unique identifier.
        /// </summary>
        /// <returns>The user unique identifier.</returns>
        public string GetUserUniqueID()
        {
            if (this._lgAbsApplog != null)
            {
                return this._lgAbsApplog.GetUserUniqueID();
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        /// <summary>
        /// clientUdid，如果没有，返回""
        /// Gets the client udid.
        /// </summary>
        /// <returns>The client udid.</returns>
        public string GetClientUdid()
        {
            if (this._lgAbsApplog != null)
            {
                return this._lgAbsApplog.GetClientUdid();
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        /// <summary>
        /// openUdid，如果没有，返回""
        /// Gets the open udid.
        /// </summary>
        /// <returns>The open udid.</returns>
        public string GetOpenUdid()
        {
            if (this._lgAbsApplog != null)
            {
                return this._lgAbsApplog.GetOpenUdid();
            }
            else
            {
                throw new NotImplementedException();
            }
        }


        /// <summary>
        /// 设置通用header
        /// </summary>
        /// <param name="key"></param>
        /// <param name="value"></param>
        public void SetCommonHeader(string key, string value)
        {
            if (this._lgAbsApplog != null)
            {
                this._lgAbsApplog.SetCommonHeader(key, value);
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        /// <summary>
        /// 移除通用header
        /// </summary>
        /// <param name="key"></param>
        public void RemoveCommonHeader(string key)
        {
            if (this._lgAbsApplog != null)
            {
                this._lgAbsApplog.RemoveCommonHeader(key);
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        /// <summary>
        /// 设置游戏公参，市场渠道，泛指：安卓买量过程中打N个包分别投放，ios只有一个包
        /// </summary>
        /// <param name="value"></param>
        public void SetChannel(string value)
        {
            if (this._lgAbsApplog != null)
            {
                this._lgAbsApplog.SetChannel(value);
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        /// <summary>
        /// 设置游戏公参，区id，泛指：西瓜区，今日头条区，抖音区等。非必须
        /// </summary>
        /// <param name="value"></param>
        public void SetZoneID(string value)
        {
            if (this._lgAbsApplog != null)
            {
                this._lgAbsApplog.SetZoneID(value);
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        /// <summary>
        /// 设置游戏公参，服务器id，泛指：需要分服游戏产品，如果用户均在同一个服务器，非必须
        /// </summary>
        /// <param name="value"></param>
        public void SetServerID(string value)
        {
            if (this._lgAbsApplog != null)
            {
                this._lgAbsApplog.SetServerID(value);
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        /// <summary>
        /// 设置游戏公参，账号id，泛指：sdk分配的用户id，一个用户id可玩多个游戏，相当于ohayoo通行证账号，接登录sdk打，非必须
        /// </summary>
        /// <param name="value"></param>
        public void SetSdkOpenId(string value)
        {
            if (this._lgAbsApplog != null)
            {
                this._lgAbsApplog.SetSdkOpenId(value);
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        /// <summary>
        /// 设置游戏公参，用户类型，泛指：正式服用户该参数打0，测试服用户该参数打1，主因测试服调资源会扰乱正常数据流
        /// </summary>
        /// <param name="value"></param>
        public void SetUserType(string value)
        {
            if (this._lgAbsApplog != null)
            {
                this._lgAbsApplog.SetUserType(value);
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        /// <summary>
        /// 设置游戏公参，角色id，泛指：产品内涉及可创建多个角色，比如魔兽世界内术士、法师等。单角色该id唯一，非必须
        /// </summary>
        /// <param name="value"></param>
        public void SetRoleID(string value)
        {
            if (this._lgAbsApplog != null)
            {
                this._lgAbsApplog.SetRoleID(value);
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        /// <summary>
        /// 设置游戏公参，用户等级，泛指：游戏内主账号或角色id，无等级体系可通过用户的最高关卡id进行替代
        /// </summary>
        /// <param name="value"></param>
        public void SetUserLevel(string value)
        {
            if (this._lgAbsApplog != null)
            {
                this._lgAbsApplog.SetUserLevel(value);
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        public void Dispose()
        {
            if (this._lgAbsApplog != null)
            {
                this._lgAbsApplog.Dispose();
            }
            else
            {
                throw new NotImplementedException();
            }
        }
    }
}