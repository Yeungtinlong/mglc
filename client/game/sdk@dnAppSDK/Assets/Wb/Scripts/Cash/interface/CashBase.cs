namespace Wb
{
    using System;
    using System.Collections;
    using System.Collections.Generic;
    using System.Text;
    using UnityEngine;
    using UnityEngine.Events;

    public enum DomainType {
        Game = 0, //游戏
        App = 1 //应用
    }

    abstract public class CashBase
    {
        public virtual void init() { }
        public virtual void setDomainType(DomainType type) { }
        public virtual void getCashConfig() { }
        public virtual void reportBalance(int redBalance, int videoNumbs) { }
        public virtual void cashMoney(int type, string openid, string accessToken, float amount, int withdrawType) { }
    }
}