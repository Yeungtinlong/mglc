
using System;
using System.Collections.Generic;
using UnityEngine;

namespace Wb
{
#if UNITY_IOS
    internal class SocialIos : SocialBase
    {
        public override void init()
        {
        }

        public override void Login(int type)
        {
            IosBridge.Login(type);

        }

        public override void GetUserInfo(int type)
        {
            IosBridge.GetUserInfo(type);

        }

        public override void Share(Dictionary<string, string> attributes)
        {
            string temp = "";
            foreach (var v in attributes)
            {
                Wb.CoreManager.Instance.Log("Social", "Key:" + v.Key + ";Value:" + v.Value);
                string keyValue = v.Key + "," + v.Value + "#";
                temp = temp + keyValue;
            }
            string result = temp.Substring(0, temp.Length - 1);

            IosBridge.Share(result);

        }

        public override void OpenWxCustomer(string companyId, string costumerUrl) 
        { 
            IosBridge.OpenWxCustomer();
        }
    }
#endif
}
