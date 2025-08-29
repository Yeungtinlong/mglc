
using System;
using System.Collections.Generic;

namespace Wb
{
    public abstract class PayBase
    {
        public virtual void init() { }
        public virtual void OrderPay(int payId) { }
        public virtual void OrderPay(int payId, int price) { }
        public virtual void OrderPay(int payId, string userData) { }
        public virtual void OrderPay(int payId, int price, string userData) { }
        public virtual void OrderPay(int payId, int price, int type, string userData) { }
        public virtual void OrderPay(int payId, int price, string giftId, string giftType, int giftNum, string levelId, string tokenType, string userdata, string payPush) { }
        public virtual void OrderPay(int payId, int price, string giftId, string giftType, int giftNum, string levelId, string tokenType, string userdata, string payPush, string productId) { }
        public virtual void OrderPay(int payId, int price, string payDesc, string giftId, string giftType, string levelId, string tokenType, string userData, string payPush, string userId, string custom) { }
        public virtual void OrderPay(Dictionary<string, string> dic, int isUseConfig) { }
        public virtual void OrderPay(string json) { }
        public virtual bool IsSupportExit() { return true; }
        public virtual void OpenExitGame() { }
        public virtual bool IsMoreGameBtn() { return false; }
        public virtual void OpenMoreGame() { }
        public virtual bool IsPayReady() { return true; }
        public virtual string GetDefaultFeeInfo() { return ""; }
        public virtual int GetDefaultPayType() { return 0; }
        public virtual bool IsBillingPointExist(string bp) { return true; }
        public virtual int GetButtonType(int id) { return 0; }
        public virtual int GetMarketType() { return 0; }
        public virtual int GetGiftCtrlFlagUse(int giftId) { return 0; }
        public virtual void OrderPayWithType(int payId, int price, int payType, string userData) { }
        public virtual void OrderPayWithType(string payId, int price, int payType, string userData) { }
        public virtual void OpenMarket(string packageName) { }
        public virtual void OpenAppraise() { }
        public virtual int[] GetLostPayList() { return new int[0]; }
        public virtual void ClearPayList(int payId) { }
        public virtual string[] GetLostTradeIdList() { return null; }
        public virtual void ClearTradeIdList(string tradeId) { }
        public virtual void QueryOrder(string orderId) { }
        public virtual void ShowPayFailDialog() { }
        public virtual void SetPayWxFirst() { }
        public virtual void SetPayZfbFirst() { }
        public virtual string[] GetLostTradeInfoList() { return null; }
        public virtual void ClearTradeInfoList(string tradeId) { }
        public virtual void SetConsumeOrderSwitch(bool isConsumer) { }
        public virtual bool GetConsumeOrderSwitch() { return true; }
        public virtual string GetUnshippedOrderList() { return ""; }
        public virtual string ConsumePayOrder(string orderId) { return ""; }
        public virtual string GetFeeInfoByType(int payType) { return ""; }
        public virtual string GetFeeItemByTypeAndId(int payType, int payId) { return ""; }
        public virtual string GetDefaultFeeItem(int payId) { return ""; }
        public virtual string GetFeeItemByTypeAndId(int payType, string payId) { return ""; }
        public virtual string GetDefaultFeeItem(string payId) { return ""; }
        public virtual void ReplenishmentPayOrder() {}
        public virtual void GetUnshippedOrderListInThread() {}
        public virtual void QueryOrderInGame(string orderId) {}
        public virtual void OrderPay(string payId, int price) { }
        public virtual void OrderPay(string payId, string userData) { }
        public virtual void OrderPay(string payId, int price, string userData) { }
        public virtual void OrderPay(string payId, int price, int type, string userData) { }
        public virtual void OrderPay(string payId, int price, string giftId, string giftType, int giftNum, string levelId, string tokenType, string userdata, string payPush) { }
        public virtual void OrderPay(string payId, int price, string giftId, string giftType, int giftNum, string levelId, string tokenType, string userdata, string payPush, string productId) { }
        public virtual void OrderPay(string payId, int price, string payDesc, string giftId, string giftType, string levelId, string tokenType, string userData, string payPush, string userId, string custom) { }
    }

}