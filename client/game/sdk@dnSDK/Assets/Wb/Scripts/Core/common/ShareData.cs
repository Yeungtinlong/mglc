#if DY_MINI_GAME
using System;
using UnityEngine;
using System.Collections.Generic;
using StarkSDKSpace.UNBridgeLib.LitJson;
using Wb.Extend;

namespace Wb
{
    [Serializable]
    public class ShareItem
    {
        public string imageUrl = "";
        public string imageNumber = "";
        public string limit = "";
        public string placement = "";
        public string title = "";
        public string param1 = "";
        public string param2 = "";
    }
    
    [Serializable]
    public class ShareData
    {
        /// <summary>
        /// 
        /// </summary>
        public int code = -1;

        /// <summary>
        /// 
        /// </summary>
        public string data = "";
        /// <summary>
        /// 
        /// </summary>
        public string message = "";
        
        public ShareItem GetRandomData(string parameter)
        {
            Log.Warning("Share","GetRandomData placement name:" + parameter);
            if (data.Length <= 0)
            {
                return null;
            }
            var  json = JsonMapper.ToObject(data);
            if (!json.ContainsKey(parameter)) return null;
            var count = json[parameter].Count;
            Debug.Log("DNSDK: Share 分享策略数量 count: " + count);
            if (count < 1) return null;
            string randomData;
            ShareItem shareItem;
            if (count == 1)
            {
                randomData = json[parameter][0].ToJson();
                Debug.Log("DNSDK: Share 随机获取策略 randomData: " + randomData);
                shareItem = (string.IsNullOrEmpty(randomData) || randomData.Trim().Length == 0) ? new ShareItem() : JsonUtility.FromJson<ShareItem>(randomData);
                return shareItem;
            }
            var index = UnityEngine.Random.Range(0, json[parameter].Count);
            Debug.Log("DNSDK: Share 随机获取策略 randomData: " + json[parameter][index].ToJson());
            randomData = json[parameter][index].ToJson();
            shareItem = (string.IsNullOrEmpty(randomData) || randomData.Trim().Length == 0) ? new ShareItem() : JsonUtility.FromJson<ShareItem>(randomData);
            return shareItem;
        }
    }
}
#endif

