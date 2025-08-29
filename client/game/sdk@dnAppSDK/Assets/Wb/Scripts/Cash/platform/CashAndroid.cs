using System.Collections.Generic;
using UnityEngine;

namespace Wb
{
    internal class CashAndroid : CashBase
    {
        public override void init()
        {
        }    
        public override void setDomainType(DomainType type)
        {
            AndroidBridge.Instance.CallFun("setDomainType", (int)type);
        }    
        public override void getCashConfig()
        {
            AndroidBridge.Instance.CallFun("getCashConfig");
        }
        public override void reportBalance(int redBalance, int videoNumbs)
        {
            AndroidBridge.Instance.CallFun("reportBalance", redBalance, videoNumbs);
        }
        public override void cashMoney(int type, string openid, string accessToken, float amount, int withdrawType)
        {
            AndroidBridge.Instance.CallFun("cashMoney", type, openid, accessToken, amount, withdrawType);
        }
    }
}