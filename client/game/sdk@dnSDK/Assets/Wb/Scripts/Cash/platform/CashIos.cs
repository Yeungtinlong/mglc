
using System.Collections;
using System.Collections.Generic;
using UnityEngine.Events;
using UnityEngine;

namespace Wb
{
#if UNITY_IOS
    internal class CashIos : CashBase
    {
        public override void init()
        {
        }
        public override void setDomainType(DomainType type) 
        {
            // IosBridge.setDomainType(type);
        }

        public override void getCashConfig()
        {
            // IosBridge.getCashConfig();
        }

        public override void reportBalance(int redBalance, int videoNumbs)
        {
            // IosBridge.reportBalance(redBalance, videoNumbs);
        }

        public override void cashMoney(int type, string openid, string accessToken, float amount, int withdrawType)
        {
            // IosBridge.cashMoney(type, openid, accessToken, amount, withdrawType)
        } 
    }
    
#endif
}