using System.Collections.Generic;
using UnityEngine;

#if UNITY_ANDROID

namespace ByteDance.Union
{
    public class LGAndroidAppLog : LGAbsApplog
    {
        /// <summary>
        /// Gets the log manager.
        /// </summary>
        /// <returns>The log manager.</returns>
        private static AndroidJavaClass GetLogManager()
        {
            return new AndroidJavaClass("com.bytedance.applog.AppLog");
        }

        /// <summary>
        /// 强制将内存的事件存储到DB中，同步执行
        /// 当发生crash时，请调用此接口.
        /// </summary>
        public override void Android_Flush()
        {
            AndroidJavaClass logManager = GetLogManager();
            if (logManager == null)
            {
                return;
            }

            var runnable = new AndroidJavaRunnable(() =>
            {
                try
                {
                    logManager.CallStatic("flush");
                }
                catch
                {
                }
            });
            LGAndroidCoreObjectFactory.GetActivity().Call("runOnUiThread", runnable);
        }

        /// <summary>
        /// 设置当前用户的唯一id；
        /// 设置一次即可，内部会存储。
        /// 每个事件，都会以'user_id'为键带上这个字段
        /// 如果未设置，事件中的'user_id'为did
        /// Sets the user unique identifier.
        /// </summary>
        /// <param name="id"> 当前用户的唯一idIdentifier.</param>
        public override void SetUserUniqueID(string id)
        {
            AndroidJavaClass logManager = GetLogManager();
            if (logManager == null)
            {
                return;
            }

            var runnable = new AndroidJavaRunnable(() =>
            {
                try
                {
                    logManager.CallStatic("setUserUniqueID", id);
                }
                catch
                {
                }
            });
            LGAndroidCoreObjectFactory.GetActivity().Call("runOnUiThread", runnable);
        }

        /// <summary>
        /// 添加自定义上报信息；
        /// 设置一次即可，内部会存储。
        /// 最终会以json格式放到AppLog的custom字段中。
        /// Sets the header info.
        /// </summary>
        /// <param name="custom">Custom 用户设置的上报信. </param>
        public override void SetHeaderInfo(Dictionary<string, object> custom)
        {
            AndroidJavaClass logManager = GetLogManager();
            if (logManager == null || custom == null)

            {
                return;
            }

            AndroidJavaObject map = new AndroidJavaObject("java.util.HashMap");
            foreach (KeyValuePair<string, object> pair in custom)
            {
                map.Call<string>("put", pair.Key, pair.Value.ToString());
            }

            var runnable = new AndroidJavaRunnable(() =>
            {
                try
                {
                    logManager.CallStatic("setHeaderInfo", map);
                }
                catch
                {
                }
            });
            LGAndroidCoreObjectFactory.GetActivity().Call("runOnUiThread", runnable);
        }

        /// <summary>
        /// 获取AB测试的配置
        /// Gets the ab config.
        /// </summary>
        /// <returns>The ab config.</returns>
        /// <param name="key">Key.</param>
        /// <param name="defaultValue">Default value.</param>
        /// <typeparam name="T">The 1st type parameter 类型，需是JSON兼容的数据类型.</typeparam>
        public override string GetAbConfig(string key, string defaultValue)
        {
            AndroidJavaClass logManager = GetLogManager();
            if (logManager == null)
            {
                return string.Empty;
            }

            string retObj = logManager.CallStatic<string>("getAbConfig", key, defaultValue);

            if (retObj != null)
            {
                return retObj;
            }

            return string.Empty;
        }

        /// <summary>
        /// 上报v3事件。
        /// Ons the event v3.
        /// </summary>
        /// <param name="label">Label. 事件名，应用内需唯一. </param>
        /// <param name="paramJson">Parameter. 事件参数. </param>
        public override void OnEventV3(string label, string paramJson)
        {
            AndroidJavaClass AppLogManagerClass =
                new AndroidJavaClass("com.ss.union.game.sdk.core.applog.AppLogManager");
            AndroidJavaObject AppLogInstance = AppLogManagerClass.CallStatic<AndroidJavaObject>("getInstance");

            AppLogInstance.CallStatic("onEventV3", label, paramJson);
        }

        /// <summary>
        /// 返回后台生成的did，如果没有，返回""
        /// Gets the did.
        /// </summary>
        /// <returns>The did.</returns>
        public override string GetDid()
        {
            AndroidJavaClass logManager = GetLogManager();
            if (logManager == null)
            {
                return string.Empty;
            }

            return logManager.CallStatic<string>("getDid");
        }

        /// <summary>
        /// 返回客户端生成的udid，如果没有，返回""
        /// global版本可能为空
        /// Gets the udid.
        /// </summary>
        /// <returns>The udid.</returns>
        public override string GetUdid()
        {
            AndroidJavaClass logManager = GetLogManager();
            if (logManager == null)
            {
                return string.Empty;
            }

            return logManager.CallStatic<string>("getUdid");
        }

        /// <summary>
        /// 返回iid，如果没有，返回""
        /// Gets the iid.
        /// </summary>
        /// <returns>The iid.</returns>
        public override string GetIid()
        {
            AndroidJavaClass logManager = GetLogManager();
            if (logManager == null)
            {
                return string.Empty;
            }

            return logManager.CallStatic<string>("getIid");
        }

        /// <summary>
        /// 返回ssid，如果没有，返回""
        /// Gets the ssid.
        /// </summary>
        /// <returns>The ssid.</returns>
        public override string GetSsid()
        {
            AndroidJavaClass logManager = GetLogManager();
            if (logManager == null)
            {
                return string.Empty;
            }

            return logManager.CallStatic<string>("getSsid");
        }

        /// <summary>
        /// UserUniqueId(user_id)，如果没有，返回""
        /// Gets the user unique identifier.
        /// </summary>
        /// <returns>The user unique identifier.</returns>
        public override string GetUserUniqueID()
        {
            AndroidJavaClass logManager = GetLogManager();
            if (logManager == null)
            {
                return string.Empty;
            }

            return logManager.CallStatic<string>("getUserUniqueID");
        }

        /// <summary>
        /// clientUdid，如果没有，返回""
        /// Gets the client udid.
        /// </summary>
        /// <returns>The client udid.</returns>
        public override string GetClientUdid()
        {
            AndroidJavaClass logManager = GetLogManager();
            if (logManager == null)
            {
                return string.Empty;
            }

            return logManager.CallStatic<string>("getClientUdid");
        }

        /// <summary>
        /// openUdid，如果没有，返回""
        /// Gets the open udid.
        /// </summary>
        /// <returns>The open udid.</returns>
        public override string GetOpenUdid()
        {
            AndroidJavaClass logManager = GetLogManager();
            if (logManager == null)
            {
                return string.Empty;
            }

            return logManager.CallStatic<string>("getOpenUdid");
        }

        public override void SetCommonHeader(string key, string value)
        {
            LGAndroidCoreObjectFactory.LGLogHeaderManager.CallStatic("setCommonHeader", key, value);
        }

        public override void RemoveCommonHeader(string key)
        {
            LGAndroidCoreObjectFactory.LGLogHeaderManager.CallStatic("removeCommonHeader", key);
        }

        public override void SetChannel(string value)
        {
            LGAndroidCoreObjectFactory.LGLogHeaderManager.CallStatic("setChannel", value);
        }

        public override void SetZoneID(string value)
        {
            LGAndroidCoreObjectFactory.LGLogHeaderManager.CallStatic("setZoneID", value);
        }

        public override void SetServerID(string value)
        {
            LGAndroidCoreObjectFactory.LGLogHeaderManager.CallStatic("setServerID", value);
        }

        public override void SetSdkOpenId(string value)
        {
            LGAndroidCoreObjectFactory.LGLogHeaderManager.CallStatic("setSdkOpenId", value);
        }

        public override void SetUserType(string value)
        {
            LGAndroidCoreObjectFactory.LGLogHeaderManager.CallStatic("setUserType", value);
        }

        public override void SetRoleID(string value)
        {
            LGAndroidCoreObjectFactory.LGLogHeaderManager.CallStatic("setRoleID", value);
        }

        public override void SetUserLevel(string value)
        {
            LGAndroidCoreObjectFactory.LGLogHeaderManager.CallStatic("setUserLevel", value);
        }

        public override void Dispose()
        {
        }
    }
}
#endif