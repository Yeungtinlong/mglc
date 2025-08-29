using System;
using System.Collections.Generic;

namespace ByteDance.Union
{
    public class LGEditorAppLog : LGAbsApplog
    {
#if UNITY_ANDROID
        public override void Android_Flush()
        {
        }
#endif

#if UNITY_IOS
        public override void iOS_ClearUserUniqueID()
        {
            
        }

        public override string iOS_GetAbSrvVersion()
        {
            return string.Empty;
        }

        public override void iOS_SetAbSrvVersion(string version)
        {
            
        }
#endif
        public override void SetUserUniqueID(string id)
        {
        }

        public override void SetHeaderInfo(Dictionary<string, object> custom)
        {
        }

        public override string GetAbConfig(string key, string defaultValue)
        {
            return string.Empty;
        }

        public override void OnEventV3(string label, string paramJson)
        {
        }

        public override string GetDid()
        {
            return string.Empty;
        }

        public override string GetUdid()
        {
            return string.Empty;
        }

        public override string GetIid()
        {
            return string.Empty;
        }

        public override string GetSsid()
        {
            return string.Empty;
        }

        public override string GetUserUniqueID()
        {
            return string.Empty;
        }

        public override string GetClientUdid()
        {
            return string.Empty;
        }

        public override string GetOpenUdid()
        {
            return string.Empty;
        }

        public override void SetCommonHeader(string key, string value)
        {
            
        }

        public override void RemoveCommonHeader(string key)
        {
            
        }

        public override void SetChannel(string value)
        {
            
        }

        public override void SetZoneID(string value)
        {
            
        }

        public override void SetServerID(string value)
        {
            
        }

        public override void SetSdkOpenId(string value)
        {
            
        }

        public override void SetUserType(string value)
        {
            
        }

        public override void SetRoleID(string value)
        {
            
        }

        public override void SetUserLevel(string value)
        {
            
        }

        public override void Dispose()
        {
            
        }
    }
}