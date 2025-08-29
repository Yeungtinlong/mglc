
using System.Collections.Generic;

namespace Wb
{
    public abstract class TjBase 
    {
        public virtual void init() { }
        public virtual void TJCustomEvent(string eventId) { }
        public virtual void TJCustomEvent(string eventId, string label) { }
        public virtual void TJCustomEvent(string eventId, string label, bool isRun) { }
        public virtual void TJCustomEvent(string eventId, Dictionary<string, string> attributes) { }
        public virtual void TJEventValue(string eventId, Dictionary<string, string> attributes,int duration) { }
        public virtual void StartLevel(string level) { }
        public virtual void FinishLevel(string level, string score) { }
        public virtual void FailLevel(string level, string score) { }
        public virtual void TJPay(double money, double coin, int source) { }
        public virtual void TJPayAndBuy(double money, string item, int number, double price, int source) { }
        public virtual void onPageStart(string sid) { }
        public virtual void onPageEnd(string sid) { }
        public virtual void ChargeResult(string tradeId) { }


        public virtual void DnCallFunc(string funcName, string arg1, string arg2, string arg3) {}
        public virtual void TjSendShowEvent(string eventId, string val) {}
        public virtual void TjSendClickEvent(string eventId, string val) {}
        public virtual void TjSendVideoShowEvent(string val) {}
        public virtual void TjSendLevelEvent(string eventId, string val) {}
        public virtual void TjSendAccountEvent(string eventId, string val) {}
        public virtual void TjSendShareEvent(string eventId, string val) {}
        public virtual void TjSendTrackingEvent(string eventId, string val) {}
        public virtual void TjPayPurchase(string orderId, int payId, int price, string giftId, string giftType, string levelId, string tokenType, string userdata, string payPush) {}
        public virtual void TjPayPurchase(string json) {}
        public virtual void TjPayCharge(string orderId, int payStatus, int isReplenish) {}
        public virtual void TjPayOnAccount(string orderId) {}
        public virtual void TjAppHomeShow(string val, bool isReportRegister) {}

        public virtual void SetTjParameter(string json) {}
        public virtual void SetTjArtifact(string json) {}
        public virtual void SetTjExtraData(string json) {}
        public virtual void LoginPost() {}
        public virtual void SetCommonParameter(string json) {}
        public virtual void SetALiYunUpData(string data) {}
        public virtual void OnHide() {}
        public virtual void OnShow() {}
    }

}