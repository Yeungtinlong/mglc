using System.Collections.Generic;

namespace Wb
{
    //[Extend.MonoSingletonPath("[Framework]/TjManager")]
    public class TjManager : Extend.MonoSingleton<TjManager, TjBase>, Extend.SingletonInterface<TjManager>
    {
        public void init()
        {
            if (mInterface == null)
            {
#if UNITY_EDITOR
                mInterface = new TjPc();
#elif UNITY_ANDROID
                mInterface = new TjAndroid();
#elif UNITY_IOS
                mInterface = new TjIos();
#else
                mInterface = new TjPc();
#endif
                mInterface.init();
            }
        }

        public void TJCustomEvent(string eventId)
        {
            mInterface.TJCustomEvent(eventId);
        }

        public void TJCustomEvent(string eventId, string label)
        {
            mInterface.TJCustomEvent(eventId, label);
        }

        public void TJCustomEvent(string eventId, Dictionary<string, object> attributes)
        {
            mInterface.TJCustomEvent(eventId, attributes);
        }

        public void TJEventValue(string eventId, Dictionary<string, object> attributes, int duration)
        {
            mInterface.TJEventValue(eventId, attributes, duration);
        }

        public void TJCustomEvent(string eventId, Dictionary<string, string> attributes)
        {
            mInterface.TJCustomEvent(eventId, attributes);
        }

        public void TJEventValue(string eventId, Dictionary<string, string> attributes, int duration)
        {
            mInterface.TJEventValue(eventId, attributes, duration);
        }

        /// <summary>
        /// 关卡开始
        /// </summary>
        /// <param name="level">关卡id</param>
        public void StartLevel(string level)
        {
            mInterface.StartLevel(level);
        }

        /// <summary>
        /// 关卡获胜
        /// </summary>
        /// <param name="level">关卡id</param>
        /// <param name="score">得分</param>
        public void FinishLevel(string level, string score)
        {
            mInterface.FinishLevel(level, score);
        }

        /// <summary>
        /// 关卡失败
        /// </summary>
        /// <param name="level">关卡id</param>
        /// <param name="score">得分</param>
        public void FailLevel(string level, string score)
        {
            mInterface.FailLevel(level, score);
        }

        public void TJPay(double money, double coin, int source)
        {
            mInterface.TJPay(money, coin, source);
        }

        public void TJPayAndBuy(double money, string item, int number, double price, int source)
        {
            mInterface.TJPayAndBuy(money, item, number, price, source);
        }

        public void onPageStart(string sid)
        {
            mInterface.onPageStart(sid);
        }

        public void onPageEnd(string sid)
        {
            mInterface.onPageEnd(sid);
        }

        /// <summary>
        /// 充值到账后上报
        /// </summary>
        /// <param name="tradeId">订单id</param>
        [System.Obsolete("TJChargeResult is obsoleted, please use TjPayOnAccount", true)]
        public void TJChargeResult(string tradeId)
        {
            mInterface.ChargeResult(tradeId);
        }

        /// <summary>
        /// 充值到账后上报
        /// </summary>
        /// <param name="tradeId">订单id</param>
        public void TjPayOnAccount(string tradeId)
        {
            mInterface.ChargeResult(tradeId);
        }

        /// <summary>
        /// 调用dnsdk中方法
        /// </summary>
        /// <param name="funcName">方法名</param>
        /// <param name="arg1">参数1</param>
        /// <param name="arg2">参数2</param>
        /// <param name="arg3">参数2</param>
        public void DnCallFunc(string funcName, string arg1 = null, string arg2 = null, string arg3 = null)
        {
            mInterface.DnCallFunc(funcName, arg1, arg2, arg3);
        }

        /// <summary>
        /// 互推展示上报
        /// </summary>
        /// <param name="eventId">事件id</param>
        /// <param name="val">额外参数json字符串</param>
        public void TjSendShowEvent(string eventId, string val)
        {
            mInterface.TjSendShowEvent(eventId, val);
        }

        /// <summary>
        /// 互推点击上报
        /// </summary>
        /// <param name="eventId">事件id</param>
        /// <param name="val">额外参数json字符串</param>
        public void TjSendClickEvent(string eventId, string val)
        {
            mInterface.TjSendClickEvent(eventId, val);
        }

        /// <summary>
        /// 激励视频展示上报
        /// </summary>
        /// <param name="eventId">事件id</param>
        /// <param name="val">额外参数json字符串</param>
        public void TjSendVideoShowEvent(string val)
        {
            mInterface.TjSendVideoShowEvent(val);
        }

        /// <summary>
        /// 关卡相关上报
        /// </summary>
        /// <param name="eventId">事件id</param>
        /// <param name="val">额外参数json字符串</param>
        public void TjSendLevelEvent(string eventId, string val)
        {
            mInterface.TjSendLevelEvent(eventId, val);
        }

        /// <summary>
        /// 统计玩家账户信息
        /// </summary>
        /// <param name="eventId">事件id</param>
        /// <param name="val">额外参数json字符串</param>
        public void TjSendAccountEvent(string eventId, string val)
        {
            mInterface.TjSendAccountEvent(eventId, val);
        }

        /// <summary>
        /// 转发上报
        /// </summary>
        /// <param name="eventId">事件id</param>
        /// <param name="val">额外参数json字符串</param>
        public void TjSendShareEvent(string eventId, string val = "")
        {
            mInterface.TjSendShareEvent(eventId, val);
        }

        /// <summary>
        /// 转化行为上报
        /// </summary>
        /// <param name="eventId">事件id</param>
        /// <param name="val">额外参数json字符串</param>
        public void TjSendTrackingEvent(string eventId, string val = "")
        {
            mInterface.TjSendTrackingEvent(eventId, val);
        }

        /// <summary>
        /// 支付内购统计
        /// </summary>
        /// <param name="orderId">订单id</param>
        /// <param name="payId">计费点</param>
        /// <param name="price">金额</param>
        /// <param name="giftId">礼包id</param>
        /// <param name="giftType">礼包类型</param>
        /// <param name="levelId">关卡ID</param>
        /// <param name="tokenType">代币类型</param>
        /// <param name="userdata">用户自定义数据</param>
        /// <param name="payPush">礼包推送：1主动点击；0被动推送</param>
        public void TjPayPurchase(string orderId, int payId, int price, string giftId, string giftType, string levelId,
            string tokenType, string userdata, string payPush)
        {
            mInterface.TjPayPurchase(orderId, payId, price, giftId, giftType, levelId, tokenType, userdata, payPush);
        }

        /// <summary>
        /// 支付内购统计
        /// </summary>
        /// <param name="payParam"></param>
        public void TjPayPurchase(PayParam payParam)
        {
            mInterface.TjPayPurchase(payParam.ToJson());
        }

        /// <summary>
        /// 充值结果上报
        /// </summary>
        /// <param name="orderId">订单id</param>
        /// <param name="payStatus">支付状态（1成功、2失败、3取消）</param>
        /// <param name="isReplenish">是否补单（1补单、0非补单）</param>
        public void TjPayCharge(string orderId, int payStatus, int isReplenish)
        {
            mInterface.TjPayCharge(orderId, payStatus, isReplenish);
        }

        public void TjPayCharge(PayChargeParam obj)
        {
            mInterface.TjPayCharge(Wb.LitJson.JsonMapper.ToJson(obj));
        }

        /// <summary>
        /// 设置上报level_id参数
        /// </summary>
        /// <param name="levelId"></param>
        public void SetTjLevelId(string levelId)
        {
            string str = "{\"level_id\":" + "\"" + levelId + "\"}";
            mInterface.SetTjParameter(str);
        }

        /// <summary>
        /// 设置上报活动进度参数
        /// </summary>
        /// <param name="json">活动json格式的字符串</param>
        public void SetTjActivityProgress(string json)
        {
            var str = "{\"activities\":" + json + "}";
            mInterface.SetTjParameter(str);
        }

        /// <summary>
        /// 设置上报道具列表参数
        /// </summary>
        /// <param name="attributes"></param>
        public void SetTjArtifact(Dictionary<string, string> attributes)
        {
            if (attributes.Count == 0)
            {
                mInterface.SetTjArtifact("{}");
                return;
            }

            var json = "{";
            foreach (var d in attributes)
            {
                json = json + string.Format("\"{0}\":\"{1}\"", d.Key, d.Value) + ",";
            }

            if (json.Length > 1)
            {
                json = json.Substring(0, json.Length - 1);
            }

            json += "}";
            Wb.CoreManager.Instance.Log("TJ", "SetTjArtifact = " + json);
            mInterface.SetTjArtifact(json);
        }

        /// <summary>
        /// 可设置事件的通用参数和值（值支持追加和替换），设置后触发的事件都默认带上该参数和值（需支持多个通用参数）
        /// </summary>
        /// <param name="attributes"></param>
        private void SetTjExtraData(Dictionary<string, string> attributes)
        {
            if (attributes.Count == 0)
            {
                mInterface.SetTjExtraData("{}");
                return;
            }

            var json = "{";
            foreach (var d in attributes)
            {
                json = json + string.Format("\"{0}\":\"{1}\"", d.Key, d.Value) + ",";
            }

            if (json.Length > 1)
            {
                json = json.Substring(0, json.Length - 1);
            }

            json += "}";
            Wb.CoreManager.Instance.Log("TJ", "SetTjExtraData = " + json);
            mInterface.SetTjExtraData(json);
        }

        /// <summary>
        /// 可设置事件的通用参数和值（值支持追加和替换），设置后触发的事件都默认带上该参数和值（需支持多个通用参数）
        /// </summary>
        /// <param name="dic"></param>
        public void SetCommonParameter(Dictionary<string, string> dic)
        {
            if (dic.Count == 0)
            {
                mInterface.SetCommonParameter("{}");
                return;
            }

            var json = "{";
            foreach (var d in dic)
            {
                json = json + string.Format("\"{0}\":\"{1}\"", d.Key, d.Value) + ",";
            }

            if (json.Length > 1)
            {
                json = json.Substring(0, json.Length - 1);
            }

            json += "}";
            mInterface.SetCommonParameter(json);
        }

        /// <summary>
        /// 设置aliyun上报数据
        /// </summary>
        /// <param name="data">string 类型数据</param>
        public void SetALiYunUpData(string data)
        {
            mInterface.SetALiYunUpData(data);
        }
    }
}