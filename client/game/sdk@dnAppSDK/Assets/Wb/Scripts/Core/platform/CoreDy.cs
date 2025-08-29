#if DY_MINI_GAME
using System;
using UnityEngine;
using StarkSDKSpace;
using System.Reflection;
using StarkSDKSpace.UNBridgeLib.LitJson;
using System.Collections.Generic;

namespace Wb
{
    //全局参数
    public static class Data
    {
        public static string openid = "";
        public static string ptOpenid = "";
        public static string unionid = "";
        public static string usercode = "";  
        public static string opencode = "";
        public static string provider = "";
        public static string appid = "";
        public static string appKey = "";
        public static string offerId = "";
        public static string cloudEnv = "";
        public static string channel = "";
        public static string dnsdkVersion = "v1.0.2";
        public static Dictionary<string, string> mQuery = new Dictionary<string, string>();
    }

    public class CoreDy : CoreBase
    {
        private readonly string loginUrl = "https://yxc.vzhifu.net/tt/codeToken/v1";

        public override void init() 
        {
        }

        private void PrintText(string msg, bool isError = false)
        {
            if (isError)
            {
                Debug.LogError("DNSDK: " + msg);
            }
            else
            {
                Debug.Log("DNSDK: " + msg);
            }
        }

        /// <summary>
        /// 小游戏sdk初始化
        /// </summary>
        /// <param name="appid"></param>
        /// <param name="appKey"></param>
        /// <param name="offerId">米大师侧申请的应用ID</param>
        /// <param name="cloudEnv">云函数的环境ID</param>
        /// <param name="payRate">根据小游戏平台配置支付时设置的支付比例（1：1、1：10、1：100）确认传1、10、100</param>
        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.AfterSceneLoad)]
        public override void miniGameInit(string appid, string appKey, string offerId, string cloudEnv, int payRate)
        {
        }

        /// <summary>
        /// 初始化渠道相关的内容
        /// </summary>
        private void InitChannel()
        {

        }

        /// <summary>
        /// 初始化基础参数
        /// </summary>
        private void InitData(Action func) 
        {
        }

        private void InitOpenid(Action<string> func = null)
        {
        }

        private void InitPtOpenid(Action<string> func = null)
        {
        }

        /// <summary>
        /// 判断当前这个接口在Container下是否可以使用，若不可以使用则提醒用户
        /// </summary>
        /// <param name="caniuse">是否可用</param>
        /// <returns></returns>
        private bool ShowTipsWhenDontUse(bool caniuse)
        {
            return false;
        }

        private string CreateLsn()
        {
            return "";
        }

        private void InitOpenCode()
        {
        }

        /// <summary>
        /// 获取openid的hash值GetOpenCode
        /// </summary>
        /// <returns></returns>
        public override string GetOpenCode() 
        { 
            return "";
        }

        private void InitPay()
        {
        }

        private void InitAd()
        {
        }
    }
}
#endif