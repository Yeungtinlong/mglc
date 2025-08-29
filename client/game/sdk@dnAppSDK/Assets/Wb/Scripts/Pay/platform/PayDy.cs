#if DY_MINI_GAME
using UnityEngine;
using StarkSDKSpace;
using StarkSDKSpace.UNBridgeLib.LitJson;
using System.Collections.Generic;
using System;
using System.Collections;

namespace Wb
{
    public class PayDy : PayBase
    {
        [Serializable]
        public class ListItem
        {
            public string payDesc = "";
            public int expireTime = 0;
            public string payType = "";
            public int code = 0;
            public string orderid = "";
            public string payPrice = "";
            public string sign = "";
            public string isConsume = "";
            public string payId = "";
            public string deviceId = "";
            public string retMsg = "";
            public string tradeState = "";
            public override string ToString() => JsonUtility.ToJson(this);
        }

        [Serializable]
        public class LostOrders
        {
            public int code = 0;
            public string sign = "";
            public List<ListItem> list = null;
            public string deviceId = "";
            public string retMsg = "";
            public override string ToString() => JsonUtility.ToJson(this);
        }

        [Serializable]
        public class PayParam
        {
            public string payId = "";
            public string orderId = "";
            public int price = 0;
            public string payDesc = "";
            public string giftId = "";
            public string giftType = "";
            public string levelId = "";
            public string tokenType = "";
            public string userData = "";
            public long timeStamp = 0;
            public PayParam() { }

            public PayParam(string payId, string orderId, int price, string payDesc, string giftId, string giftType, string levelId, string tokenType, string userData)
            {
                this.payId = payId;
                this.orderId = orderId;
                this.price = price;
                this.payDesc = payDesc;
                this.giftId = giftId;
                this.giftType = giftType;
                this.levelId = levelId;
                this.tokenType = tokenType;
                this.userData = userData;
                timeStamp = TimeUtils.GetCurrentTimeMs();
            }

            public string GetPayId() => payId;
            public string GetOrderId() => orderId;
            public int GetPrice() => price;
            public string GetUserData() => userData;
            public override string ToString() => JsonUtility.ToJson(this);
        }

        private readonly string payUrl = "https://yxc.vzhifu.net/pay/order/v1/";

        private List<string> lostTrades = new List<string>();

        private bool isAutoConsumer = true; //自动消单开关，默认由sdk自动消单

        public override void init()
        {
            if (CanIUse.StarkPayService.PayModuleInit)// 有版本需求
            {
                //初始化支付接口，减少支付时卡顿时间
                StarkSDK.API.GetStarkPayService().PayModuleInit();
            }

            //初始化时进行补单查询
            CheckOrderIds();
        }

        private string DictionaryToJson(Dictionary<string, string> dict)
        {
            var js = "{";
            foreach (var item in dict)
            {
                js += "\"" + item.Key + "\":\"" + item.Value + "\",";
            }
            js = js.Substring(0, (js.Length - 1)) + "}";
            return js;
        }

        private string Base64Encode(string plainText)
        {
            var plainTextBytes = System.Text.Encoding.UTF8.GetBytes(plainText);
            return Convert.ToBase64String(plainTextBytes);
        }

        /// <summary>
        /// 获取订单id
        /// </summary>
        /// <param name="payId">计费点id</param>
        /// <param name="payPrice">价格</param>
        /// <param name="payDesc">描述</param>
        public override void GetTradeOrderId(string payId, string payPrice, string payDesc)
        {
            var channel = PlayerPrefs.GetString("customChannel", "");
            if (channel.Length == 0) channel = "tt";

            var dic = new Dictionary<string, string>
            {
                {"appid", Data.appid},
                {"prjid", Data.appid},
                {"deviceId", Data.openid},
                {"chaid", channel},
                {"payId", payId},
                {"payPrice", payPrice},
                {"payType", "118"},
                {"payDesc", payDesc},
                {"timestamp", "" + TimeUtils.GetCurrentTimeMs()}
            };
            var md5str = ToolManager.Instance.GenSign(Data.appKey, dic);
            dic.Add("sign", md5str);
            var json = DictionaryToJson(dic);
            Debug.Log("DNSDK: GetTradeOrderId json: " + json);
            ToolManager.Instance.HttpRequest(payUrl + "generate", "value=" + Base64Encode(json),
                response =>
                {
                    JsonData jsonData = JsonMapper.ToObject(response);
                    if (jsonData["code"].ToString() == "200")
                    {
                        PayManager.Instance.OrderCheckCallBack("1#generate#" + response);
                    }
                    else
                    {
                        PayManager.Instance.OrderCheckCallBack("0#generate#" + response);
                    }
                },
                errMsg =>
                {
                    PayManager.Instance.OrderCheckCallBack("-1#generate#" + errMsg);
                }
            );
        }

        /// <summary>
        /// 消单
        /// </summary>
        /// <param name="orderId">订单id</param>
        public override void ConsumeOrder(string orderId)
        {
            var dic = new Dictionary<string, string>
            {
                {"appid", Data.appid},
                {"transactionId", orderId},
                {"timestamp", "" + TimeUtils.GetCurrentTimeMs()}
            };
            var md5str = ToolManager.Instance.GenSign(Data.appKey, dic);
            dic.Add("sign", md5str);
            var json = DictionaryToJson(dic);
            Debug.Log("DNSDK: ConsumeOrder json: " + json);
            ToolManager.Instance.HttpRequest(payUrl + "consume", "value=" + Base64Encode(json),
                response =>
                {
                    JsonData jsonData = JsonMapper.ToObject(response);
                    if (jsonData["code"].ToString() == "200")
                    {
                        PayManager.Instance.OrderCheckCallBack("1#consume#" + response);
                    }
                    else
                    {
                        PayManager.Instance.OrderCheckCallBack("0#consume#" + response);
                    }
                    RemoveLocalOrder(orderId);
                },
                errMsg =>
                {
                    PayManager.Instance.OrderCheckCallBack("-1#consume#" + errMsg);
                }
            );
        }

        ///<summary>
        ///生成随机字符串 
        ///</summary>
        ///<param name="length">目标字符串的长度</param>
        ///<returns>指定长度的随机字符串</returns>
        private string GetRandomString(int length)
        {
            byte[] b = new byte[4];
            new System.Security.Cryptography.RNGCryptoServiceProvider().GetBytes(b);
            System.Random r = new System.Random(BitConverter.ToInt32(b, 0));
            string s = null, str = "test001";
            str += "0123456789";
            str += "abcdefghijklmnopqrstuvwxyz";
            str += "ABCDEFGHIJKLMNOPQRSTUVWXYZ";
            for (int i = 0; i < length; i++)
            {
                s += str.Substring(r.Next(0, str.Length - 1), 1);
            }
            return s;
        }

        /// <summary>
        /// 查询订单
        /// </summary>
        /// <param name="orderId">订单id</param>
        public override void QueryOrder(string orderId)
        {
            var dic = new Dictionary<string, string>
            {
                ["appid"] = Data.appid,
                ["transactionId"] = orderId,
                ["nonceStr"] = GetRandomString(25),
                ["timestamp"] = "" + TimeUtils.GetCurrentTimeMs()
            };
            var md5str = ToolManager.Instance.GenSign(Data.appKey, dic);
            dic.Add("sign", md5str);
            var json = DictionaryToJson(dic);
            Debug.Log("DNSDK: QueryOrder json: " + json);
            ToolManager.Instance.HttpRequest(payUrl + "query", "value=" + Base64Encode(json),
                response =>
                {
                    //服务器有返回就移除定时器
                    Extend.TimerTask.RemoveTaskByTarget("query_order");
                    JsonData jsonData = JsonMapper.ToObject(response);
                    if (jsonData["code"].ToString() == "200")
                    {
                        PayManager.Instance.OrderCheckCallBack("1#query#" + response);
                    }
                    else
                    {
                        PayManager.Instance.OrderCheckCallBack("0#query#" + response);
                    }
                },
                errMsg =>
                {
                    //网络原因失败
                    Debug.Log("DNSDK: QueryOrder errMsg: " + errMsg);
                    if (Extend.TimerTask.HaveTargetTask("query_order"))
                    {
                        Debug.Log("DNSDK: 已存在 query_order 定时器不需要再创建");
                    }
                    else
                    {
                        //启动定时器，延时3s再次请求,循环请求15次服务器有返回则停止定时器
                        Extend.TimerTask.AddTask(3, (rTimes) =>
                        {
                            if (rTimes <= 0)
                            {
                                //定时器循环次数达到上限
                                Debug.Log("DNSDK: QueryOrder 定时器循环次数达到上限，停止请求");
                                Extend.TimerTask.RemoveTaskByTarget("query_order");
                                PayManager.Instance.OrderCheckCallBack(String.Format("{0}#query#{1}", -1, errMsg));
                            }
                            else
                            {
                                //网络原因失败，再次请求
                                Debug.Log("DNSDK: QueryOrder 网络原因失败，再次请求");
                                QueryOrder(orderId);
                            }
                        },
                        "query_order",
                        15);
                    }
                }
            );
        }

        /// <summary>
        /// 获取掉单列表，游戏端调用
        /// </summary>
        public override void GetLostOrder()
        {
            var dic = new Dictionary<string, string>
            {
                {"appid", Data.appid},
                {"deviceId", Data.openid},
                {"timestamp", "" + TimeUtils.GetCurrentTimeMs()}
            };
            var md5str = ToolManager.Instance.GenSign(Data.appKey, dic);
            dic.Add("sign", md5str);
            var json = DictionaryToJson(dic);
            Debug.Log("DNSDK: GetLostOrder json: " + json);
            ToolManager.Instance.HttpRequest(payUrl + "shipped", "value=" + Base64Encode(json),
                response =>
                {
                    JsonData jsonData = JsonMapper.ToObject(response);
                    if (jsonData["code"].ToString() == "200")
                    {
                        PayManager.Instance.OrderCheckCallBack("1#shipped#" + response);
                    }
                    else
                    {
                        PayManager.Instance.OrderCheckCallBack("0#shipped#" + response);
                    }
                },
                errMsg =>
                {
                    PayManager.Instance.OrderCheckCallBack("-1#shipped#" + errMsg);
                }
            );
        }

        /// <summary>
        /// 保存订单id到本地
        /// </summary>
        /// <param name="payParam">订单信息</param>
        private void SaveOrderToLocal(PayParam payParam)
        {
            JsonData local = null;
            string json = PlayerPrefs.GetString("wb_pay_params", "");
            if (json.Length == 0 || json.Equals("{}"))
            {
                local = new JsonData
                {
                    [payParam.GetOrderId()] = payParam.ToString()
                };
            }
            else
            {
                local = JsonMapper.ToObject(json);
                local[payParam.GetOrderId()] = payParam.ToString();
            }
            PlayerPrefs.SetString("wb_pay_params", local.ToJson());
        }

        /// <summary>
        /// 删除本地订单id
        /// </summary>
        /// <param name="orderId"></param>
        private void RemoveLocalOrder(string orderId)
        {
            string json = PlayerPrefs.GetString("wb_pay_params", "");
            Debug.Log("DNSDK: wb_pay_params json: " + json);
            if (json.Length == 0) return;
            JsonData local = JsonMapper.ToObject(json);
            if (local.ContainsKey(orderId))
            {
                local.Remove(orderId);
            }
            Debug.Log("DNSDK: wb_pay_params ToJson: " + local.ToJson());
            PlayerPrefs.SetString("wb_pay_params", local.ToJson());
        }

        /// <summary>
        /// 获取未发货订单列表
        /// </summary>
        private void Get_Lost_Order(Action<int, string> callback)
        {
            var dic = new Dictionary<string, string>
            {
                {"appid", Data.appid},
                {"deviceId", Data.openid},
                {"timestamp", "" + TimeUtils.GetCurrentTimeMs()}
            };
            var md5str = ToolManager.Instance.GenSign(Data.appKey, dic);
            dic.Add("sign", md5str);
            var json = DictionaryToJson(dic);
            Debug.Log("DNSDK: GetLostOrder json: " + json);
            ToolManager.Instance.HttpRequest(payUrl + "shipped", "value=" + Base64Encode(json),
                response =>
                {
                    JsonData jsonData = JsonMapper.ToObject(response);
                    if (jsonData["code"].ToString() == "200")
                    {
                        //查询成功
                        callback?.Invoke(1, response);
                    }
                    else
                    {
                        callback?.Invoke(0, response);
                    }
                },
                errMsg =>
                {
                    //网络原因失败
                    callback?.Invoke(-1, errMsg);
                }
            );
        }

        private void Consume_Order(string orderId, Action<int, string> callback)
        {
            var dic = new Dictionary<string, string>
            {
                {"appid", Data.appid},
                {"transactionId", orderId},
                {"timestamp", "" + TimeUtils.GetCurrentTimeMs()}
            };
            var md5str = ToolManager.Instance.GenSign(Data.appKey, dic);
            dic.Add("sign", md5str);
            var json = DictionaryToJson(dic);
            Debug.Log("DNSDK: ConsumeOrder json: " + json);
            ToolManager.Instance.HttpRequest(payUrl + "consume", "value=" + Base64Encode(json),
                response =>
                {
                    JsonData jsonData = JsonMapper.ToObject(response);
                    if (jsonData["code"].ToString() == "200")
                    {
                        callback?.Invoke(1, response);
                    }
                    else
                    {
                        callback?.Invoke(0, response);
                        RemoveLocalOrder(orderId);
                    }
                },
                errMsg =>
                {
                    callback?.Invoke(-1, errMsg);
                }
            );
        }

        /// <summary>
        /// 查询订单
        /// </summary>
        /// <param name="orderId">订单id</param>
        /// <param name="payId">计费点id</param>
        /// <param name="userData">用户自定义数据</param>
        /// <param name="callBack">回调</param>
        /// <param name="errCode">支付回调的错误码</param>
        private void Query_Order(string orderId, string payId, string userData, Action callBack = null, int errCode = 100)
        {
            var dic = new Dictionary<string, string>
            {
                ["appid"] = Data.appid,
                ["transactionId"] = orderId,
                ["nonceStr"] = GetRandomString(25),
                ["timestamp"] = "" + TimeUtils.GetCurrentTimeMs()
            };
            var md5str = ToolManager.Instance.GenSign(Data.appKey, dic);
            dic.Add("sign", md5str);
            var json = DictionaryToJson(dic);
            Debug.Log("DNSDK: Query_Order json: " + json);
            ToolManager.Instance.HttpRequest(payUrl + "query", "value=" + Base64Encode(json),
                response =>
                {
                    AndroidUIManager.HideProgressPopup();
                    Extend.TimerTask.RemoveTaskByTarget("Pay_Query_Order");
                    Debug.Log("DNSDK: Query_Order response: " + response);
                    //服务器有返回就移除定时器
                    Extend.TimerTask.RemoveTaskByTarget("query_order");
                    ListItem jsonData = JsonUtility.FromJson<ListItem>(response);
                    if (jsonData.code == 200 && jsonData.tradeState.Equals("SUCCESS"))
                    {
                        //根据开关进行消单处
                        if (isAutoConsumer)
                        {
                            Debug.LogFormat("DNSDK: Query_Order 支付成功，自动消单已开启sdk自动请求消单 orderid = " + orderId);
                            //消单
                            Consume_Order(orderId, (r, i) =>
                            {
                                Debug.LogFormat("DNSDK: Consume_Order ret = {0} info = {1}", r, i);
                            });
                        }
                        else
                        {
                            Debug.LogFormat("DNSDK: Query_Order 支付成功，自动消单已关闭由游戏处理消单逻辑 orderid = " + orderId);
                        }
                        //支付成功；回调到游戏
                        PayManager.Instance.PayCheckCallBack(payId + "#Paysuccess#" + userData + "#" + orderId);
                        //内购统计支付结果上报
                        TjManager.Instance.TjPayCharge(orderId, 1, 0);
                        //移除本地订单记录
                        RemoveLocalOrder(orderId);
                    }
                    else
                    {
                        if (-2  == errCode)
                        {
                            //支付取消
                            PayManager.Instance.PayCheckCallBack(payId + "#Paycancel#" + userData + "#" + orderId);
                            //内购统计支付结果上报
                            TjManager.Instance.TjPayCharge(orderId, 3, 0);
                        }
                        else
                        {
                            //查询订单后回调到游戏
                            PayManager.Instance.PayCheckCallBack(payId + "#Payfail#" + userData + "#" + orderId);
                            //内购统计支付结果上报
                            TjManager.Instance.TjPayCharge(orderId, 2, 0);
                        }
                        //移除本地订单记录
                        RemoveLocalOrder(orderId);
                    }
                },
                errMsg =>
                {
                    Extend.TimerTask.RemoveTaskByTarget("Pay_Query_Order");
                    //网络原因失败
                    Debug.Log("DNSDK: Query_Order errMsg: " + errMsg);
                    if (Extend.TimerTask.HaveTargetTask("query_order"))
                    {
                        Debug.Log("DNSDK: Query_Order 已存在 query_order 定时器不需要再创建");
                    }
                    else
                    {
                        //启动定时器，延时3s再次请求,循环请求15次服务器有返回则停止定时器
                        Extend.TimerTask.AddTask(3, (rTimes) =>
                        {
                            if (rTimes <= 0)
                            {
                                AndroidUIManager.HideProgressPopup();
                                //定时器循环次数达到上限
                                Debug.Log("DNSDK: Query_Order 定时器循环次数达到上限，停止请求");
                                Extend.TimerTask.RemoveTaskByTarget("query_order");
                                //网络原因导致查询失败，将结果通知游戏。由游戏进一步处理
                                PayManager.Instance.PayCheckCallBack(payId + "#PayNetError#" + userData + "#" + orderId);
                            }
                            else
                            {
                                //网络原因失败，再次请求
                                Debug.Log("DNSDK: Query_Order 网络原因失败，再次请求");
                                Query_Order(orderId, payId, userData, null, errCode);
                            }
                        },
                        "query_order",
                        15);
                    }
                }
            );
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
        /// <param name="callFun">回调</param>
        public override void OrderPay(int payId, int price, string payDesc, string giftId, string giftType, string levelId, string tokenType, string userData, string payPush)
        {
            AndroidUIManager.ShowProgressPopup("支付中...");
            PayManager.Instance.GetTradeOrderId(payId, "" + price, payDesc, (ret, info) =>
            {
                AndroidUIManager.HideProgressPopup();
                if (ret == 1)
                {
                    var jsonData = JsonMapper.ToObject(info);
                    var orderId = jsonData["transactionId"].ToString();
                    TjManager.Instance.TjPayPurchase(orderId, payId, price, giftId, giftType, levelId, tokenType, userData, payPush);
                    if (CanIUse.StarkPayService.RequestGamePayment)//有版本要求
                    {
                        PayParam payParam = new PayParam(payId, orderId, price, payDesc, giftId, giftType, levelId, tokenType, userData);
                        var cp_extra = new JsonData
                        {
                            ["appid"] = Data.appid,
                            ["userdata"] = userData,
                            ["openid"] = Data.openid,
                            ["payname"] = payId,
                            ["channel"] = Data.channel
                        };
                        //保存订单id到本地
                        SaveOrderToLocal(payParam);
                        //初始化支付参数
                        var orderInfoParams = new Dictionary<string, object>
                        {
                            //支付的类型, 目前仅为"game"
                            ["mode"] = "game",
                            //环境配置，目前合法值仅为"0"
                            ["env"] = "0",
                            // 固定值: CNY。币种
                            ["currencyType"] = "CNY",
                            //申请接入时的平台，目前仅为"android"
                            ["platform"] = "android",
                            //金币购买数量，金币数量必须满足：金币数量*金币单价 = 限定价格等级（详见下方 buyQuantity 限制说明。开发者可以在字节小游戏平台的“支付”tab 设置游戏币单价）
                            ["buyQuantity"] = price / 10,
                            ["zoneId"] = 1,
                            //游戏开发者自定义的唯一订单号，订单支付成功后通过服务端支付结果回调回传
                            ["customId"] = orderId,
                            //用户自定义额外信息,支付结果回调信息包含此字段， 基础库版本低于1.55.0没有此字段
                            ["extraInfo"] = cp_extra.ToJson()
                        };
                        StarkSDK.API.GetStarkPayService().RequestGamePayment(orderInfoParams,
                            () =>
                            {
                                AndroidUIManager.ShowProgressPopup("支付中...");
                                Extend.TimerTask.RemoveTaskByTarget("Pay_Query_Order");
                                Debug.Log("DNSDK: Pay success - 支付异常两秒后再查询订单");
                                Extend.TimerTask.AddTask(2, (rTimes) =>
                                {
                                    //支付成功后查询订单状态
                                    Query_Order(orderInfoParams["customId"].ToString(), payId, userData);
                                }, "Pay_Query_Order");
                            },
                            (errCode, errMsg) =>
                            {
                                Debug.Log("DNSDK: Pay failed - errCode: " + errCode + ", errMsg: " + errMsg);
                                AndroidUIManager.ShowProgressPopup("支付中...");
                                Extend.TimerTask.RemoveTaskByTarget("Pay_Query_Order");
                                Debug.Log("DNSDK: Pay fail - 支付异常两秒后再查询订单");
                                Extend.TimerTask.AddTask(2, (rTimes) =>
                                {
                                    //支付异常两秒后再查询订单
                                    Query_Order(orderInfoParams["customId"].ToString(), payId, userData, null, errCode);
                                }, "Pay_Query_Order");
                            }
                        );
                    }
                    else
                    {
                        //抖音版本过低，不支持支付功能
                        TjManager.Instance.TjPayPurchase(orderId, payId, price, giftId, giftType, levelId, tokenType, userData, payPush);
                        Debug.Log("DNSDK: 不支持RequestGamePayment接口调用");
                        PayManager.Instance.PayCheckCallBack(payId + "#Payfail#" + userData + "#" + orderId);
                    }
                }
                else
                {
                    //orderId获取失败
                    TjManager.Instance.TjPayPurchase("", payId, price, giftId, giftType, levelId, tokenType, userData, payPush);
                    Debug.Log("DNSDK: orderId 获取失败");
                    PayManager.Instance.PayCheckCallBack(payId + "#Payfail#" + userData + "#");
                }
            });
        }

        /// <summary>
        /// 查询补单
        /// </summary>
        private void CheckOrderIds()
        {
            lostTrades.Clear();
            Get_Lost_Order((ret, info) =>
            {
                Debug.LogFormat("DNSDK: CheckOrderIds success ret = {0} info = {1}", ret, info);
                if (1 == ret)
                {
                    //收到服务器返回，移除定时器
                    Extend.TimerTask.RemoveTaskByTarget("CheckOrderIds");
                    var lostOrders = JsonUtility.FromJson<LostOrders>(info);
                    if (lostOrders.list.Count > 0)
                    {
                        Debug.LogFormat("DNSDK: CheckOrderIds 有可补订单，开始补单逻辑");
                        //查询到有可补订单，请求消单同时添加到补单列表中
                        foreach (var item in lostOrders.list)
                        {
                            //根据开关进行消单处理
                            if (isAutoConsumer)
                            {
                                Debug.LogFormat("DNSDK: CheckOrderIds 查询到有可补订单，自动消单开启sdk自动消单 orderid = " + item.orderid);
                                //消单
                                Consume_Order(item.orderid, (r, i) =>
                                {
                                    Debug.LogFormat("DNSDK: Consume_Order ret = {0} info = {1}", r, i);
                                });
                            }
                            else
                            {
                                Debug.LogFormat("DNSDK: CheckOrderIds 查询到有可补订单，自动消单已关闭由游戏处理消单逻辑 orderid = " + item.orderid);
                            }
                            string userData = "";
                            string json = PlayerPrefs.GetString("wb_pay_params", "");
                            Debug.Log("DNSDK: CheckOrderIds 本地订单 json: " + json);
                            //使用本地订单获取userdata数据
                            if (json.Length > 5 && !json.Equals("{}"))
                            {
                                try
                                {
                                    JsonData local = JsonMapper.ToObject(json);
                                    IDictionary dic = local as IDictionary;
                                    foreach (string key in dic.Keys)
                                    {
                                        Debug.Log("DNSDK: CheckOrderIds 请求订单补单 key: " + key.ToString() + "   value: " + dic[key].ToString());
                                        if (key == item.orderid && !(dic[key].ToString()).Equals("{}"))
                                        {
                                            //请求订单补单
                                            var payParam = JsonUtility.FromJson<PayParam>(dic[key].ToString());
                                            userData = payParam.GetUserData();
                                            break;
                                        }
                                    }
                                }
                                catch (Exception e)
                                {
                                    Debug.Log("DNSDK: CheckOrderIds 订单数据不是json格式，无法获取用户的userdata " + e.ToString());
                                    throw;
                                }
                            }
                            //内购统计上报
                            TjManager.Instance.TjPayCharge(item.orderid, 1, 1);
                            lostList.Add(String.Format("{0}#{1}#{2}", item.orderid, item.payId, userData));
                            RemoveLocalOrder(item.orderid);
                        }
                    }
                    else
                    {
                        string json = PlayerPrefs.GetString("wb_pay_params", "");
                        Debug.Log("DNSDK: CheckOrderIds 本地订单 json: " + json);
                        if (json.Length > 5 && !json.Equals("{}"))
                        {
                            try
                            {
                                JsonData local = JsonMapper.ToObject(json);
                                IDictionary dic = local as IDictionary;
                                foreach (string key in dic.Keys)
                                {
                                    Debug.Log("DNSDK: CheckOrderIds 将本地缓存的订单上报 orderid = " + key);
                                    //内购统计上报
                                    TjManager.Instance.TjPayCharge(key, 2, 1);
                                }
                            }
                            catch (Exception e)
                            {
                                Debug.Log("DNSDK: CheckOrderIds 订单数据不是json格式，无法获取用户的userdata " + e.ToString());
                                throw;
                            }
                        }
                        PlayerPrefs.SetString("wb_pay_params", "");// 清空本地订单记录
                        Debug.Log("DNSDK: CheckOrderIds 补单列表为空无需补单");
                    }
                }
                else if (-1 == ret)
                {
                    //网络错误，再次请求
                    if (Extend.TimerTask.HaveTargetTask("CheckOrderIds"))
                    {
                        Debug.Log("DNSDK: CheckOrderIds 已存在 CheckOrderIds 定时器不需要再创建");
                    }
                    else
                    {
                        //启动定时器，延时3s再次请求,循环请求15次服务器有返回则停止定时器
                        Extend.TimerTask.AddTask(3, (rTimes) =>
                        {
                            if (rTimes <= 0)
                            {
                                //定时器循环次数达到上限
                                Extend.TimerTask.RemoveTaskByTarget("CheckOrderIds");
                                Debug.Log("DNSDK: CheckOrderIds 定时器循环次数达到上限，停止补单请求");
                            }
                            else
                            {
                                //请求失败，再次发起补单请求
                                Debug.Log("DNSDK: CheckOrderIds 请求失败，再次发起补单请求");
                                CheckOrderIds();
                            }
                        },
                        "CheckOrderIds",
                        15);
                    }
                }
                else
                {
                    //收到服务器返回，移除定时器
                    Extend.TimerTask.RemoveTaskByTarget("CheckOrderIds");
                    Debug.Log("DNSDK: CheckOrderIds 服务器返回失败，暂不处理");
                }
            });
        }

        //补单列表orderId#payId#userData
        public List<string> lostList = new List<string>();
        //获取补单列表
        public override string[] GetLostTradeInfoList()
        {
            if (lostList.Count > 0)
            {
                return lostList.ToArray();
            }
            return null;
        }

        //根据orderId删除订单
        public override void ClearTradeInfoList(string orderId)
        {
            for (int i = lostList.Count - 1; i >= 0; i--)
            {
                if (lostList[i].IndexOf(orderId) != -1)
                {
                    lostList.RemoveAt(i);
                    break;
                }
            }
        }

        public override void SetConsumeOrderSwitch(bool isConsumer)
        {
            isAutoConsumer = isConsumer;
        }

        public override bool GetConsumeOrderSwitch()
        {
            return isAutoConsumer;
        }
    }
}
#endif