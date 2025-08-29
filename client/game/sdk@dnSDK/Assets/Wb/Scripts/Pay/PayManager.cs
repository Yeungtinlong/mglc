using System;
using System.Collections.Generic;
using System.Linq;
using UnityEngine;
using Wb.Extend;

#if UNITY_WEBGL && !DY_MINI_GAME
using System.Runtime.CompilerServices;
using WeChatWASM;
#endif

#if DY_MINI_GAME
using StarkSDKSpace;
#endif

namespace Wb
{
    /// <summary>
    /// 支付状态
    /// </summary>
    public enum PayStatus
    {
        PaySuccess = 1, // 支付成功
        PayFail = 0, // 支付失败
        PayCancel = -1, // 支付取消
        PayNetError = 2, // 网络错误，需做补单处理
    }
    
#if  UNITY_WEBGL || DY_MINI_GAME
    /// <summary>
    /// 小游戏支付比例
    /// </summary>
    public enum MiniPayRate
    {
        Yi = 1, // 1：1
        Shi = 10, // 1：10
        Bai = 100, // 1：100
    }
    
    /// <summary>
    /// 小游戏虚拟支付版本
    /// </summary>
    public enum MiniPayVer
    {
        Ver1 = 1, // 虚拟支付1.0
        Ver2 = 2, // 虚拟支付2.0
    }
#endif

    [Serializable]
    public class LostTrade
    {
        public string tradeId = ""; //订单id
        public int payId; //计费点id
        public string userData = ""; //用户自定义数据，最长16个字节
        public string GetTradeId() { return tradeId; }
        public int GetPayId() { return payId; }
        public string GetUserData() { return userData; }
    }

    /// <summary>
    /// payId/price/payDesc/payCode/userdata/giftId/giftType/giftNum/levelId/tokenType 字段必传
    /// </summary>
    [Serializable]
    public class PayParam
    {
        /// <summary>
        /// 计费点 支付payId -【必填】
        /// </summary>
        private int _payId = 0;
        public int PayId => _payId;
        /// <summary>
        /// 金额单位分 -【必填】 
        /// </summary>
        private int _price = 0;
        public int Price => _price;
        /// <summary>
        /// 商品描述 -【必填】
        /// </summary>
        private string _payDesc = "";
        public string PayDesc => _payDesc ?? "";
        /// <summary>
        /// 计费点对应的code
        /// </summary>
        private string _payCode = "";
        public string PayCode => _payCode ?? "";
        /// <summary>
        /// 用户自定义数据
        /// </summary>
        private string _userData = "";
        public string UserData => _userData ?? "";
        /// <summary>
        /// 礼包id，没有的话写计费点payId
        /// </summary>
        private string _giftId = "";
        public string GiftId => _giftId ?? "";
        /// <summary>
        /// 礼包类型
        /// </summary>
        private string _giftType = "";
        public string GiftType => _giftType ?? "";
        /// <summary>
        /// 礼包价值，没有可填写price金额值 -【必填】
        /// </summary>
        private int _giftPrice = 0;
        public int GiftPrice => _giftPrice;
        /// <summary>
        /// 礼包数量，一次购买了几份，最小值为1 -【必填】
        /// </summary>
        private int _giftNum = 1;
        public int GiftNum => _giftNum;
        /// <summary>
        /// 关卡ID
        /// </summary>
        private string _levelId = "";
        public string LevelId => _levelId ?? ""; 
        /// <summary>
        /// 代币类型（当礼包类型为代币礼包时，传参。否则传空串）
        /// </summary>
        private string _tokenType = "";
        public string TokenType => _tokenType ?? ""; 
        /// <summary>
        /// 用户自定义数据
        /// </summary>
        private string _custom = "";
        public string Custom => _custom ?? "";  
        /// <summary>
        /// 礼包推送：1主动点击；0被动推送
        /// </summary>
        private string _payPush = "";
        public string PayPush => _payPush ?? "1";    
        /// <summary>
        /// 用户的账号ID，无账号游戏为空。最长128个字符
        /// </summary>
        private string _userId = "";
        public string UserId => _userId ?? "";    
        /// <summary>
        /// 自定义上报参数, 这里的数据将会全部上报
        /// </summary>
        public Dictionary<string, object> extraParam = new Dictionary<string, object>();
        /// <summary>
        /// 是否使用计费点配置，false不使用true使用
        /// </summary>
        private bool _isUseConfig = true;
        
        private string _orderId = "";
        public string OrderId
        {
            get => _orderId ?? "";
            set => _orderId = value;
        }
#if DY_MINI_GAME
        private int _errCode = 0;
        public int ErrCode
        {
            get => _errCode;
            set => _errCode = value;
        }
#endif
#if !UNITY_WEBGL && !DY_MINI_GAME
        /// <summary>
        /// sdk使用计费点配置
        /// </summary>
        /// <param name="payId">计费点id</param>
        /// <param name="giftId">礼包id，没有的话写计费点payId</param>
        /// <param name="giftType">礼包类型</param>
        /// <param name="giftNum">礼包数量，一次购买了几份，最小值为1</param>
        /// <param name="giftPrice">礼包价值，没有可填写price金额值</param>
        /// <param name="levelId">关卡ID</param>
        /// <param name="tokenType">代币类型（当礼包类型为代币礼包时，传参。否则传空串）</param>
        /// <param name="custom">用户自定义数据代替userdata（截取16个字符赋值userdata）,最长128个字符</param>
        /// <param name="payPush">礼包推送：1主动点击；0被动推送</param>
        /// <param name="userId">户的账号ID，无账号游戏为空。最长128个字符</param>
        public PayParam(int payId, string giftId, string giftType, int giftNum, int giftPrice, string levelId, string tokenType, string custom, string payPush, string userId)
        {
            _payId = payId;
            _isUseConfig = true;
            _giftId = giftId;
            _giftType = giftType;
            _giftNum = giftNum;
            _levelId = levelId;
            _tokenType = tokenType;
            _custom = custom;
            _userData = custom;
            _payPush = payPush;
            _userId = userId;
            _giftPrice = giftPrice;
        }
#endif

        /// <summary>
        /// sdk不使用计费点配置
        /// </summary>
        /// <param name="payId">计费点id</param>
        /// <param name="price">金额</param>
        /// <param name="payDesc">商品描述</param>
        /// <param name="payCode">支付code</param>
        /// <param name="giftId">礼包id，没有的话写计费点payId</param>
        /// <param name="giftType">礼包类型</param>
        /// <param name="giftNum">礼包数量，一次购买了几份，最小值为1</param>
        /// <param name="giftPrice">礼包价值，没有可填写price金额值</param>
        /// <param name="levelId">关卡ID</param>
        /// <param name="tokenType">代币类型（当礼包类型为代币礼包时，传参。否则传空串）</param>
        /// <param name="custom">用户自定义数据代替userdata（截取16个字符赋值userdata）,最长128个字符</param>
        /// <param name="payPush">礼包推送：1主动点击；0被动推送</param>
        /// <param name="userId">户的账号ID，无账号游戏为空。最长128个字符</param>
        public PayParam(int payId, int price, string payDesc, string payCode, string giftId, string giftType, int giftNum, int giftPrice, string levelId, string tokenType, string custom, string payPush, string userId)
        {
            _payId = payId;
            _price = price;
            _payDesc = payDesc;
            _payCode = payCode;
            _isUseConfig = false;
            _giftId = giftId;
            _giftType = giftType;
            _giftNum = giftNum;
            _levelId = levelId;
            _tokenType = tokenType;
            _custom = custom;
            _userData = custom;
            _payPush = payPush;
            _userId = userId;
            _giftPrice = giftPrice;
        }
        /// <summary>
        /// 转字典
        /// </summary>
        /// <returns></returns>
        public Dictionary<string, string> ToDic()
        {
            var dic = new Dictionary<string, string>
            {
                { "id", _payId.ToString() },
                { "price", _price.ToString() },
                { "payDesc", _payDesc },
                { "payCode", _payCode },
                { "userdata", _userData },
                { "giftId", _giftId },
                { "giftType", _giftType },
                { "giftNum", _giftNum.ToString() },
                { "giftPrice", _giftPrice.ToString() },
                { "levelId", _levelId },
                { "tokenType", _tokenType },
                { "custom", _custom },
                { "payPush", _payPush },
                { "userId", _userId },
                { "isUseConfig", _isUseConfig ? "1": "0" }
            };
            //将额外参数添加到Dictionary中
            if (extraParam == null) return dic;
            foreach (var item in extraParam.Where(item => !dic.ContainsKey(item.Key)))
            {
                dic.Add(item.Key, item.Value as string);
            }
            return dic;
        }
        
        /// <summary>
        /// 转字典
        /// </summary>
        /// <returns></returns>
        private Dictionary<string, object> _ToDic()
        {
            var dic = new Dictionary<string, object>
            {
                { "id", _payId },
                { "price", _price },
                { "payDesc", _payDesc },
                { "payCode", _payCode },
                { "userdata", _userData },
                { "giftId", _giftId },
                { "giftType", _giftType },
                { "giftNum", _giftNum },
                { "giftPrice", _giftPrice},
                { "levelId", _levelId },
                { "tokenType", _tokenType },
                { "custom", _custom },
                { "payPush", _payPush },
                { "userId", _userId },
                { "isUseConfig", _isUseConfig ? "1": "0" }
            };
            if (!_isUseConfig) return dic;
            dic["payDesc"] = "";
            dic["payCode"] = "";
            return dic;
        }
        
        /// <summary>
        /// 携带额外参数转json字符串
        /// </summary>
        /// <returns>json字符串</returns>
        public string ToJson()
        {
            var dic = _ToDic();
            var str = "{";
            foreach (var item in dic)
            {
                if (item.Value is string)
                {
                    str += "\"" + item.Key + "\":" + "\"" + item.Value+ "\",";
                }
                else
                {
                    str += "\"" + item.Key + "\":" + item.Value+ ",";
                }
            }
            if (extraParam != null)
            {
                var ext = "{";
                foreach (var item in extraParam)
                {
                    if (item.Value is string)
                    {
                        ext += "\"" + item.Key + "\":" + "\"" + item.Value+ "\",";
                    }
                    else
                    {
                        ext += "\"" + item.Key + "\":" + item.Value+ ",";
                    }
                }
                ext = ext.Substring(0, ext.Length - 1) + "}";
                if (extraParam.Count > 0)
                {
                    str += "\"extParams\":" + ext + "}";
                }
                else
                {
                    str = str.Substring(0, str.Length - 1) + "}";
                }
            }
            else
            {
                str = str.Substring(0, str.Length - 1) + "}";
            }
            return str;
        }
    }
    
    /// <summary>
    /// 计费点配置
    /// </summary>
    [Serializable]
	public class FeeItem
	{
		/// <summary>
		/// 计费点
		/// </summary>
		public int ID = 0;

		/// <summary>
		/// 金额
		/// </summary>
		public int price = 0;

		/// <summary>
		/// code
		/// </summary>
		public string code = "";

		/// <summary>
		/// 描述
		/// </summary>
		public string desc = "";

		/// <summary>
		/// 折扣
		/// </summary>
		public string giftPercent = "";
	}
    
    [Serializable]
    public class QueryOrderInfo
    {
        /// <summary>
        /// 钻石礼包#https://yyx.vigame.cn/MergeZoo/small.png#等待客服发送充值链接#https://yyx.vigame.cn/MergeZoo/big.png#custom_test
        /// </summary>
        public string payDesc = "";

        /// <summary>
        /// 
        /// </summary>
        public int code = 0;

        /// <summary>
        /// 
        /// </summary>
        public string expireTime = "";

        /// <summary>
        /// 
        /// </summary>
        public string payType = "";

        /// <summary>
        /// 
        /// </summary>
        public string payPrice = "-1";

        /// <summary>
        /// 
        /// </summary>
        public string isConsume = "";

        /// <summary>
        /// 
        /// </summary>
        public string payId = "-1";

        /// <summary>
        /// 查询成功
        /// </summary>
        public string retMsg = "";

        /// <summary>
        /// 
        /// </summary>
        public string deviceId = "";

        /// <summary>
        /// 
        /// </summary>
        public string tradeState = "";
    }

    /// <summary>
    /// 支付管理模块
    /// 接入文档：https://vimedia.feishu.cn/wiki/wikcn9T9KC0ONo4sEtdcq5XNC4n
    /// </summary>
    public class PayManager : Extend.MonoSingleton<PayManager, PayBase>, Extend.SingletonInterface<PayManager>
    {
        /// <summary>
        /// 支付回调
        /// </summary>
        /// <param name="payStatus">支付状态</param>
        /// <param name="payId">计费点id</param>
        /// <param name="userData">自定义参数</param>
        /// <param name="orderId">订单id</param>
        public delegate void OrderPayCallbackHandler(PayStatus payStatus, int payId, string userData, string orderId);
        // 正常支付回调
        private OrderPayCallbackHandler _payCallFun = null;
        // 补单回调
        private OrderPayCallbackHandler _inventoryCallFun = null;
        // 订单记录
        private string _tradeId = "";
        private const string Tag = "PAY";
        public void init()
        {
            if (mInterface == null)
            {
#if UNITY_ANDROID
    #if DY_MINI_GAME
                mInterface = new PayDy();
    #else
                mInterface = new PayAndroid();
    #endif
#elif UNITY_IOS
                mInterface = new PayIos();
#elif UNITY_WEBGL
    #if DY_MINI_GAME
                mInterface = new PayDy();
    #else
                mInterface = new PayWeb();
    #endif
#else
                mInterface = new PayPc();
#endif
                mInterface.init();
            }
        }
        
#if DY_MINI_GAME
#if UNITY_WEBGL
        private void Start()
        {
            Log.Debug(Tag, "设置onAppShow回调");
            StarkSDK.API.GetStarkAppLifeCycle().onAppShow += () =>
            {
                Log.Debug(Tag, "OnShow 切换到前台时执行");
                OnAppShow();
            };
        }
#else
        //游戏进入后台时执行该方法 pause为true 切换回前台时pause为false
        public void OnApplicationPause(bool pauseStatus)
        {
            if (pauseStatus)
            {
                //切换到后台时执行
                Log.Debug(Tag, "OnApplicationPause 切换到后台时执行 pauseStatus: true");
            }
            else
            {
                //切换到前台时执行，游戏启动时执行一次
                Log.Debug(Tag, "OnApplicationPause 切换到前台时执行，游戏启动时执行一次 pauseStatus: false");
                OnAppShow();
            }
        }   
#endif  
#endif

#if !UNITY_WEBGL && !DY_MINI_GAME       
        //支付
        public void OrderPay(int payId, OrderPayCallbackHandler callFun)
        {
            _payCallFun = callFun;
            mInterface.OrderPay(payId);
        }
        //支付
        [System.Obsolete("此方法已过时，请使用PayParam参数的OrderPay方法替代", true)]
        public void OrderPay(int payId, int price, OrderPayCallbackHandler callFun)
        {
            _payCallFun = callFun;
            mInterface.OrderPay(payId, price);
        }
        //支付
        [System.Obsolete("此方法已过时，请使用PayParam参数的OrderPay方法替代", true)]
        public void OrderPay(int payId, string userData, OrderPayCallbackHandler callFun)
        {
            _payCallFun = callFun;
            mInterface.OrderPay(payId, userData);
        }
        //支付
        [System.Obsolete("此方法已过时，请使用PayParam参数的OrderPay方法替代", true)]
        public void OrderPay(int payId, int price, string userData, OrderPayCallbackHandler callFun)
        {
            _payCallFun = callFun;
            mInterface.OrderPay(payId, price, userData);
        }
        //支付
        [System.Obsolete("此方法已过时，请使用PayParam参数的OrderPay方法替代", true)]
        public void OrderPay(int payId, int price, int type, string userData, OrderPayCallbackHandler callFun)
        {
            _payCallFun = callFun;
            mInterface.OrderPay(payId, price, type, userData);
        }
        /// <summary>
        /// 内购支付统计
        /// </summary>
        /// <param name="payId">计费点</param>
        /// <param name="price">金额单位分</param>
        /// <param name="giftId">礼包id，没有的话写计费点payId</param>
        /// <param name="giftType">礼包类型</param>
        /// <param name="giftNum">礼包数量，一次购买了几份，最小值为1</param>
        /// <param name="levelId">关卡ID</param>
        /// <param name="tokenType">代币类型（当礼包类型为代币礼包时，传参。否则传空串）</param>
        /// <param name="userdata">用户自定义数据</param>
        /// <param name="payPush">礼包推送：1主动点击；0被动推送</param>
        /// <param name="callFun">回调</param>
        [System.Obsolete("此方法已过时，请使用PayParam参数的OrderPay方法替代", true)]
        public void OrderPay(int payId, int price, string giftId, string giftType, int giftNum, string levelId, string tokenType, string userdata, string payPush, OrderPayCallbackHandler callFun)
        {
            _payCallFun = callFun;
            mInterface.OrderPay(payId, price, giftId, giftType, giftNum, levelId, tokenType, userdata, payPush);
        }

        /// <summary>
        /// 内购支付统计
        /// </summary>
        /// <param name="payId">计费点</param>
        /// <param name="price">金额单位分</param>
        /// <param name="giftId">礼包id，没有的话写计费点payId</param>
        /// <param name="giftType">礼包类型</param>
        /// <param name="giftNum">礼包数量，一次购买了几份，最小值为1</param>
        /// <param name="levelId">关卡ID</param>
        /// <param name="tokenType">代币类型（当礼包类型为代币礼包时，传参。否则传空串）</param>
        /// <param name="userdata">用户自定义数据</param>
        /// <param name="payPush">礼包推送：1主动点击；0被动推送</param>
        /// <param name="productId">iOS支付商品id</param>
        /// <param name="callFun">回调</param>
        [System.Obsolete("此方法已过时，请使用PayParam参数的OrderPay方法替代", true)]
        public void OrderPay(int payId, int price, string giftId, string giftType, int giftNum, string levelId, string tokenType, string userdata, string payPush, string productId, OrderPayCallbackHandler callFun) 
        {
            _payCallFun = callFun;
            mInterface.OrderPay(payId, price, giftId, giftType, giftNum, levelId, tokenType, userdata, payPush, productId);
        }

        /// <summary>
        /// 小游戏-内购统计支付
        /// </summary>
        /// <param name="payId">计费点</param>
        /// <param name="price">金额单位分</param>
        /// <param name="payDesc">商品描述</param>
        /// <param name="giftId">礼包id，没有的话写计费点payId</param>
        /// <param name="giftType">礼包类型</param>
        /// <param name="levelId">关卡ID</param>
        /// <param name="tokenType">代币类型（当礼包类型为代币礼包时，传参。否则传空串）</param>
        /// <param name="userData">用户自定义数据</param>
        /// <param name="payPush">礼包推送：1主动点击；0被动推送</param>
        /// <param name="userId">用户的账号ID，无账号游戏为空。最长128个字符</param>
        /// <param name="custom">产品自定义拓传参数。最长128个字符</param>
        /// <param name="callFun">回调</param>
        [System.Obsolete("此方法已过时，请使用PayParam参数的OrderPay方法替代", true)]
        public void OrderPay(int payId, int price, string payDesc, string giftId, string giftType, string levelId, string tokenType, string userData, string payPush, string userId, string custom, OrderPayCallbackHandler callFun)
        {
            _payCallFun = callFun;
            mInterface.OrderPay(payId, price, payDesc, giftId, giftType, levelId, tokenType, userData, payPush, userId, custom);
        }


        /// <summary>
        /// 内购统计支付
        /// </summary>
        /// <param name="isUseConfig">是否使用计费点配置，0不使用非0使用</param>
        /// <param name="payParam">支付参数</param>
        /// <param name="callFun">回调</param>
        [System.Obsolete("此方法已过时，请使用PayParam参数的OrderPay方法替代", true)]
        public void OrderPay(int isUseConfig, PayParam payParam, OrderPayCallbackHandler callFun)
        {
            _payCallFun = callFun;
            mInterface.OrderPay(payParam.ToDic(), isUseConfig);
        }

        /// <summary>
        /// 内购统计支付
        /// </summary>
        /// <param name="isUseConfig">是否使用计费点配置，0不使用非0使用</param>
        /// <param name="dic">支付参数：keys id/price/payDesc/payCode/userdata 字段必传，payType/payPush/custom 字段选填，如果不传则用默认的类型，id、price 是int 类型，其他是string 类型</param>
        /// <param name="callFun">回调</param>
        [System.Obsolete("此方法已过时，请使用PayParam参数的OrderPay方法替代", true)]
        public void OrderPay(int isUseConfig, Dictionary<string, string> dic, OrderPayCallbackHandler callFun)
        {
            _payCallFun = callFun;
            mInterface.OrderPay(dic, isUseConfig);
        }

        /// <summary>
        /// 通用-内购统计支付
        /// </summary>
        /// <param name="payParam">支付参数</param>
        /// <param name="callFun"></param>
        public void OrderPay(PayParam payParam, OrderPayCallbackHandler callFun)
        {
            _payCallFun = callFun;
            mInterface.OrderPay(payParam.ToJson());
        }
        
#else
        /// <summary>
        /// 小游戏支付
        /// </summary>
        /// <param name="ver">小游戏支付版本，1:虚拟支付1.0版; 2:虚拟支付2.0版</param>
        /// <param name="payParam">支付参数</param>
        /// <param name="rate">根据小游戏平台配置支付时设置的支付比例（1：1、1：10、1：100）确认传1、10、100</param>
        /// <param name="callFun"></param>
        public void MiniPay(MiniPayVer ver, PayParam payParam, OrderPayCallbackHandler callFun = null)
        {
            _payCallFun = callFun;
#if DY_MINI_GAME
            mInterface.MiniPay(payParam);
#else
            mInterface.MiniPay((int)ver, payParam.ToJson());
#endif
        }
#endif
        public int GetGiftCtrlFlagUse(int giftId) { return mInterface.GetGiftCtrlFlagUse(giftId); }
        // ReSharper disable Unity.PerformanceAnalysis
        public bool IsSupportExit() { return mInterface.IsSupportExit(); }
        // ReSharper disable Unity.PerformanceAnalysis
        public void OpenExitGame() { mInterface.OpenExitGame(); }
        public bool IsMoreGameBtn() { return mInterface.IsMoreGameBtn(); }
        public void OpenMoreGame() { mInterface.OpenMoreGame(); }
        public bool IsPayReady() { return mInterface.IsPayReady(); }
        public string GetDefaultFeeInfo() { return mInterface.GetDefaultFeeInfo(); }

        /// <summary>
        /// 设置补单回调
        /// 调用该接口会触发sdk补单流程
        /// 根据实际情况确认调用时机
        /// </summary>
        /// <param name="callFun">支付回调</param>
        public void SetInventoryCallBack(OrderPayCallbackHandler callFun)
        {
            ReplenishmentPayOrder();
            _inventoryCallFun = callFun;
        }

        public void PayCheckCallBack(string param)
        {
            Log.Debug(Tag, "PayCheckCallBack param = " + param);
            if(_inventoryCallFun == null && _payCallFun == null) return;
            var paramList = param.Split(new char[] { '#' }, 4);
            var payId = Convert.ToInt32(paramList[0]);
            var resultStr = paramList[1];
            var userData = paramList[2];
            var tId = "";
            if (paramList.Length > 3)
            {
                tId = paramList[3];
#if DY_MINI_GAME
                if (tId.Length > 10 && ContainsOrder(tId))
                {
                    Log.Debug(Tag, "PayCheckCallBack该笔订单已发奖orderId = " + paramList[3]);
                    return; // 订单已发过奖励
                }
#endif
                if(_tradeId == tId && tId.Length > 10)
                {
                    Log.Debug(Tag, "PayCheckCallBack 同一订单多次回调");
                    return; //同一订单多次回调
                }
                _tradeId = tId;
            }
            var status = PayStatus.PayFail;
            switch (resultStr)
            {
                case "Paysuccess":
                    status = PayStatus.PaySuccess;
                    break;
                case "Payfail":
                    status = PayStatus.PayFail;
                    break;
                case "Paycancel":
                    status = PayStatus.PayCancel;
                    break;
                case "PayNetError":
                    // 防止网络原因失败导致的补单拦截
                    _tradeId = "1"; 
                    // 微信小游戏使用的状态，网络错误，需做补单处理
                    status = PayStatus.PayNetError;
                    break;
                case "a":
                    status = PayStatus.PaySuccess;
                    break;
                case "b":
                    status = PayStatus.PayFail;
                    break;
                case "c":
                    status = PayStatus.PayCancel;
                    break;
                case "d":
                    // 防止网络原因失败导致的补单拦截
                    _tradeId = "1"; 
                    // 微信小游戏使用的状态，网络错误，需做补单处理
                    status = PayStatus.PayNetError;
                    break;
            }

#if DY_MINI_GAME
            if(_payCallFun != null) {
                Log.Debug(Tag, "PayCheckCallBack 执行支付回调");
                _payCallFun?.Invoke(status, payId, userData, tId);
                _payCallFun = null;
            } else {
                Log.Debug(Tag, "PayCheckCallBack 执行补单回调");
                _inventoryCallFun?.Invoke(status, payId, userData, tId);
            }
#else
    #if UNITY_WEBGL
            var hideLoadingOption = new HideLoadingOption
            {
                success = _ => { Log.Debug(Tag, "PayCheckCallBack hideLoadingOption 执行success回调"); },
                fail = _=> { Log.Debug(Tag, "PayCheckCallBack hideLoadingOption 执行fail回调"); },
                noConflict = true
            };
    #endif
            if(_payCallFun != null)
            {
                Log.Debug(Tag, "PayCheckCallBack 执行支付回调");
                if (status == PayStatus.PaySuccess || status == PayStatus.PayFail)
                {
                    var count = 0; // 查询次数
    #if UNITY_WEBGL
                    var showLoadingOption = new ShowLoadingOption
                    {
                        title = "支付中...",
                        mask = true,
                        success = _ => { Log.Debug(Tag, "PayCheckCallBack showLoadingOption 执行success回调"); },
                        fail = _ => { Log.Debug(Tag, "PayCheckCallBack showLoadingOption 执行fail回调"); }
                    };
                    WX.ShowLoading(showLoadingOption);
    #endif
                    // 查询回调
                    void Callback(int ret, string result)
                    {
                        Log.Debug(Tag, "PayCheckCallBack 移除query_order定时器");
                        TimerTask.RemoveTaskByTarget("query_order");
                        if (ret >= 0)
                        {
    #if UNITY_WEBGL
                            WX.HideLoading(hideLoadingOption);
    #endif
                            Log.Debug(Tag, "PayCheckCallBack 查询成功 result:" + result);
                            var info = (string.IsNullOrEmpty(result) || result.Trim().Length == 0) ? new QueryOrderInfo() : JsonUtility.FromJson<QueryOrderInfo>(result);
                            Log.Debug(Tag, "PayCheckCallBack 查询成功 isConsume:" + info.isConsume);
                            Log.Debug(Tag, "PayCheckCallBack 查询成功 tradeState:" + info.tradeState);
                            if (result.Contains("tradeState") && result.Contains("isConsume") && info.isConsume.Equals("false") && info.tradeState.Equals("SUCCESS"))
                            {
                                _payCallFun?.Invoke(PayStatus.PaySuccess, int.Parse(info.payId), userData, tId);
                            }
                            else
                            {
                                if (ret == 1)
                                {
                                     _payCallFun?.Invoke(PayStatus.PayFail, int.Parse(info.payId), userData, tId);
                                } 
                                else 
                                {
                                    _payCallFun?.Invoke(PayStatus.PayFail, payId, userData, tId);
                                }
                            }
                            _payCallFun = null;
                        }
                        else
                        {
                            if (count >= 5)
                            {
                                // 防止网络原因失败导致的补单拦截
                                _tradeId = "1"; 
    #if UNITY_WEBGL 
                                WX.HideLoading(hideLoadingOption);
    #endif
                                Log.Debug(Tag, "PayCheckCallBack QueryOrder 定时器循环次数达到上限，停止请求");
                                _payCallFun?.Invoke(PayStatus.PayNetError, payId, userData, tId);
                                _payCallFun = null;
    #if UNITY_WEBGL
                                WX.ShowModal(new ShowModalOption()
                                {
                                    title = "发货通知",
                                    content = "抱歉，道具似乎没有到账，请重启游戏恢复哦",
                                    cancelText = "取消",
                                    confirmText = "重启",
                                    showCancel = true,
                                    success = (res) =>
                                    {
                                        if (res.confirm)
                                        {
                                            WX.RestartMiniProgram(null);
                                        }
                                    }
                                });
    #endif
                            } else {
                                Log.Debug(Tag, "PayCheckCallBack 查询失败 继续查询 result:" + result);
                                // 启动定时器，延时3s再次请求
                                TimerTask.AddTask(3, (rTimes) =>
                                {
                                    count++;
                                    // 网络原因失败，再次请求
                                    Log.Debug(Tag, "PayCheckCallBack QueryOrder 网络原因失败，再次请求");
                                    QueryOrderInGame(tId, Callback);
                                }, "query_order");
                            }
                        }
                    }
                    // TimerTask.RemoveTaskByTarget("query_order");
                    Log.Debug(Tag, "PayCheckCallBack 添加query_order定时器, 3s秒后执行");
                    TimerTask.AddTask(3, (rTimes) =>
                    {
                        count++;
                        Log.Debug(Tag, "PayCheckCallBack QueryOrder 收到结果回调查询订单状态");
                        QueryOrderInGame(tId, Callback);
                    }, "query_order");
                }
                else
                {
    #if UNITY_WEBGL
                    WX.HideLoading(hideLoadingOption);
    #endif
                    _payCallFun?.Invoke(status, payId, userData, tId);
                    _payCallFun = null;
                }
            } else {
    #if UNITY_WEBGL
                WX.HideLoading(hideLoadingOption);
    #endif
                Log.Debug(Tag, "PayCheckCallBack 执行补单回调");
                _inventoryCallFun?.Invoke(status, payId, userData, tId);
            }
#endif
            if (tId.Length > 0)
            {
                ClearTradeInfoList(tId);
            }
        }

        public int GetDefaultPayType() { return mInterface.GetDefaultPayType(); }
        public bool IsBillingPointExist(string bp) { return mInterface.IsBillingPointExist(bp); }
        public int GetButtonType(int id) { return mInterface.GetButtonType(id); }
        public int GetMarketType() { return mInterface.GetMarketType(); }
        public void OrderPayWithType(int payId, int price, int payType, string userData, OrderPayCallbackHandler callFun)
        {
            _payCallFun = callFun;
            mInterface.OrderPayWithType(payId, price, payType, userData);
        }
        public void OpenMarket(string packageName)
        {
            mInterface.OpenMarket(packageName);
        }
        public void OpenAppraise()
        {
            mInterface.OpenAppraise();
        }

        public void ShowExitPanel()
        {
            if (IsSupportExit())
            {
                OpenExitGame();
                return;
            }
            object[] objects = Resources.FindObjectsOfTypeAll(typeof(Canvas));
            foreach (object obj in objects)
            {
                Canvas canvas = obj as Canvas;
                Transform transform = Extend.Sys.FindChild(canvas.transform, "ExitPanel");
                if (transform) transform.gameObject.SetActive(true);

            }
        }

        /// <summary>
        /// 小游戏支付相关回调
        /// </summary>
        /// <param name="ret">-1网络错误或其他问题导致；0失败；1成功</param>
        /// <param name="result"></param>
        public delegate void OrderCallback(int ret, string result);
        private Dictionary<string, Queue<OrderCallback>> orderCallback = new Dictionary<string, Queue<OrderCallback>>();

        /// <summary>
        /// 设置小游戏支付相关回调
        /// </summary>
        /// <param name="action"></param>
        /// <param name="callFun"></param>
        private void SetOrderCallback(string action, OrderCallback callFun)
        {
            if (!orderCallback.ContainsKey(action))
            {
                orderCallback[action] = new Queue<OrderCallback>();
            }
            orderCallback[action].Enqueue(callFun);
        }

        /// <summary>
        /// 小游戏-获取支付订单id
        /// -1网络错误；0失败；1成功；
        /// </summary>
        /// <param name="userId"></param>
        /// <param name="custom"></param>
        /// <param name="payId">计费id</param>
        /// <param name="payPrice">金额(分)</param>
        /// <param name="payDesc">描述</param>
        /// <param name="callFun"></param>
        public void GetTradeOrderId(string userId, string custom, string payId, string payPrice, string payDesc, OrderCallback callFun)
        {
            SetOrderCallback("generate", callFun);
            mInterface.GetTradeOrderId(userId, custom, payId, payPrice, payDesc);
        }

        /// <summary>
        /// 小游戏-通知服务器消耗订单(补单)
        /// -1网络错误；0失败；1成功；
        /// </summary>
        /// <param name="orderId">订单id</param>
        /// <param name="callFun"></param>
        [System.Obsolete("此方法已过时，不建议使用", true)]
        private void ConsumeOrder(string orderId, OrderCallback callFun)
        {
            SetOrderCallback("consume", callFun);
            mInterface.ConsumeOrder(orderId);
        }

        /// <summary>
        /// 小游戏-查询订单
        /// -1网络错误；0失败；1成功；
        /// </summary>
        /// <param name="orderId">订单id</param>
        /// <param name="callFun"></param>
        [System.Obsolete("此方法已过时，建议使用CheckOrder", true)]
        public void QueryOrder(string orderId, OrderCallback callFun)
        {
            SetOrderCallback("query", callFun);
            mInterface.QueryOrder(orderId);
        }

        /// <summary>
        /// 小游戏-查询未发货订单列表
        /// -1网络错误；0失败；1成功；
        /// </summary>
        /// <param name="callFun"></param>
        [System.Obsolete("此方法已过时，建议使用GetUnshippedOrderListInThread", true)]
        public void GetLostOrder(OrderCallback callFun)
        {
            SetOrderCallback("shipped", callFun);
            mInterface.GetLostOrder();
        }

        /// <summary>
        /// 小游戏-支付相关回调
        /// </summary>
        /// <param name="param"></param>
        public void OrderCheckCallBack(string info)
        {
            //-1网络错误或其他问题导致；0失败；1成功
            int status = 0;
            Log.Debug(Tag, "PayManager GameParam OrderCheckCallBack info = " + info);
            string[] paramList = info.Split(new char[] { '#' }, 3);
            string ret = paramList[0];
            string action = paramList[1];
            string json = paramList[2]; //json字符串
            if (orderCallback.ContainsKey(action))
            {
                if (ret.Equals("1"))
                {
                    status = 1;
                }
                else if (ret.Equals("-1"))
                {
                    status = -1;
                }
                else if (ret.Equals("0"))
                {
                    status = 0;
                }
                var cb = orderCallback[action].Dequeue();
                cb?.Invoke(status, json);
            }
        }

        /// <summary>
        /// 显示支付失败弹窗
        /// </summary>
        public void ShowPayFailDialog(OrderPayCallbackHandler callFun)
        {
            _payCallFun = callFun;
            mInterface.ShowPayFailDialog();
        }

        /// <summary>
        /// 设置微信支付优先
        /// </summary>
        public void SetPayWxFirst()
        {
            mInterface.SetPayWxFirst();
        }

        /// <summary>
        /// 设置支付宝支付优先
        /// </summary>
        public void SetPayZfbFirst()
        {
            mInterface.SetPayZfbFirst();
        }

        /// <summary>
        /// 获取补单订单id列表, 数据为tradeId、payId和userData拼接的字符串
        /// tradeId + "#" + payId + "#" + userData
        /// </summary>
        /// <returns></returns>
        [System.Obsolete("此方法已过时，不建议使用", true)]
        private List<LostTrade> GetLostTradeInfoList()
        {
            List<LostTrade> lostTrades = new List<LostTrade>();
            string[] tradeInfo = mInterface.GetLostTradeInfoList();
            if (tradeInfo != null && tradeInfo.Length > 0)
            {
                for (var i = 0; i < tradeInfo.Length; i++)
                {
                    string str = tradeInfo[i];
                    Log.Debug(Tag, "tradeInfo = " + str);
                    string[] param = str.Split('#');
                    if (param.Length >= 2 && int.TryParse(param[1], out int payId))
                    {
                        var trade = new LostTrade
                        {
                            tradeId = param[0],
                            payId = payId,
                            userData = param[2]
                        };
                        lostTrades.Add(trade);
                    }
                }
            }
            return lostTrades;
        }

        /// <summary>
        /// 根据订单id删除
        /// </summary>
        /// <param name="tradeId"></param>
        private void ClearTradeInfoList(string tradeId)
        {
            mInterface.ClearTradeInfoList(tradeId);
        }
        
#if UNITY_WEBGL
        /// <summary>
        /// 小游戏-查询订单
        /// -1网络错误；0失败；1成功；
        /// </summary>
        /// <param name="orderId">订单id</param>
        /// <param name="callFun"></param>
        [System.Obsolete("该方法小游戏和apk回调不同，请使用UNITY_WEBGL区分逻辑")]
        public void CheckOrder(string orderId, OrderCallback callFun)
        {
            SetOrderCallback("query", callFun);
            mInterface.QueryOrder(orderId);
        }
#else 
        /// <summary>
        /// apk-查询订单
        /// </summary>
        /// <param name="orderId">订单id</param>
        /// <param name="callFun">PayStatus, payId, userData, orderId</param>
        [System.Obsolete("该方法小游戏和apk回调不同，请使用UNITY_WEBGL区分逻辑")]
        public void CheckOrder(string orderId, OrderPayCallbackHandler callFun)
        {
            _payCallFun = callFun;
            mInterface.QueryOrder(orderId);
        }
#endif
        /// <summary>
        /// 设置自动消单开关
        /// false关闭sdk自动消单有游戏自己处理
        /// true或不设置默认开启sdk主动消单
        /// </summary>
        /// <param name="isConsumer">true or false</param>
        [System.Obsolete("此方法已过时，不建议使用", true)]
        private void SetConsumeOrderSwitch(bool isConsumer)
        {
            mInterface.SetConsumeOrderSwitch(isConsumer);
        }

        /// <summary>
        /// 获取自动消单开关
        /// </summary>
        /// <returns>默认返回true</returns>
        [System.Obsolete("此方法已过时，不建议使用", true)]
        public bool GetConsumeOrderSwitch()
        {
            return mInterface.GetConsumeOrderSwitch();
        }

        /// <summary>
        /// 获取未发货订单列表
        /// 成功：{"code":200,"orders":[{"orderId":"202209151556560500ulvmzk","expireTime":"1663401416","tradeState":"SUCCESS","payDesc":"123","payId":"1","payPrice":"1","payType":"113"}]}
        /// 失败：{"code":-1,"orders":[]}
        /// </summary>
        /// <returns>默认返回服务器返回的内容</returns>
        [System.Obsolete("此方法已过时，请使用GetUnshippedOrderListInThread", true)]
        public string GetUnshippedOrderList() 
        { 
            return mInterface.GetUnshippedOrderList();
        }
        
        /// <summary>
        /// 获取未发货订单列表
        /// 成功：{"code":200,"orders":[{"orderId":"202209151556560500ulvmzk","expireTime":"1663401416","tradeState":"SUCCESS","payDesc":"123","payId":"1","payPrice":"1","payType":"113"}]}
        /// 失败：{"code":-1,"orders":[]}
        ///  -1网络错误或其他问题导致；0失败；1成功
        /// </summary>
        public void GetUnshippedOrderListInThread(OrderCallback callFun) 
        { 
            SetOrderCallback("shipped", callFun);
            mInterface.GetUnshippedOrderListInThread();
        }

        /// <summary>
        /// 订单消耗
        /// 成功：{"consumeSuccess":true,"orderId":"20220915190947347gova80j","resultCode":200}
        /// 失败：{"errorMsg":"订单ID不能为空","consumeSuccess":false,"resultCode":-1}
        /// </summary>
        /// <param name="orderId"></param>
        [System.Obsolete("此方法已过时，不建议使用", true)]
        private string ConsumePayOrder(string orderId) 
        { 
            return mInterface.ConsumePayOrder(orderId);
        }
        
        /// <summary>
        /// 根据支付类型获取计费点信息
        /// </summary>
        /// <param name="payType">支付类型</param>
        /// <returns></returns>
        public string GetFeeInfoByType(int payType)
        {
            return mInterface.GetFeeInfoByType(payType); 
        }

        /// <summary>
        /// 根据计费点id获取计费信息
        /// </summary>
        /// <param name="payType">支付类型</param>
        /// <param name="payId">计费点</param>
        /// <returns>FeeItem</returns>
        public FeeItem GetFeeItemByTypeAndId(int payType, int payId)
        {
            var info = mInterface.GetFeeItemByTypeAndId(payType, payId);
            Log.Debug(Tag, "Pay GetFeeItemByTypeAndId FeeItem: " + info);
            var feeItem = info.Length > 0 ? JsonUtility.FromJson<FeeItem>(info) : null;
            return feeItem; 
        }

        /// <summary>
        /// 根据计费点id获取默认支付类型的计费点信息
        /// </summary>
        /// <param name="payId">计费点</param>
        /// <returns>FeeItem</returns>
        public FeeItem GetDefaultFeeItem(int payId)
        {
            var info = mInterface.GetDefaultFeeItem(payId);
            Log.Debug(Tag, "Pay GetDefaultFeeItem FeeItem: " + info);
            var feeItem = info.Length > 0 ? JsonUtility.FromJson<FeeItem>(info) : null;
            return feeItem; 
        }

        /// <summary>
        /// 开启补单逻辑
        /// </summary>
        private void ReplenishmentPayOrder() 
        {
            mInterface.ReplenishmentPayOrder();
        }
        
        public void QueryOrderInGame(string orderId, OrderCallback callFun)
        {
            Log.Debug(Tag, "PayManager QueryOrderInGame orderId: " + orderId);
            SetOrderCallback("query", callFun);
            mInterface.QueryOrderInGame(orderId);
        }

#if DY_MINI_GAME
        public void TtConsumeOrder(string orderId, string timeTag)
        {
            mInterface.TtConsumeOrder(orderId, timeTag);
        }
        
        private void OnAppShow()
        {
            //切换到前台时执行，游戏启动时执行一次
            Log.Debug(Tag, "OnAppShow 切换到前台时执行");
            if (_inventoryCallFun != null)
            {
                Log.Debug(Tag, "OnAppShow OnShow 已置补单回调触发补单");
                mInterface.OnShow(true);
            }
            else
            {
                Log.Error(Tag, "OnAppShow OnShow 未设置补单回调不触发补单");
                mInterface.OnShow(false);
            }
        }

        /// <summary>
        /// 判断dic是否存在该value的接口
        /// </summary>
        /// <param name="value"></param>
        /// <returns></returns>
        private bool ContainsOrder(string value)
        {
            return mInterface.ContainsOrder(value);
        }
#endif
    }
}


