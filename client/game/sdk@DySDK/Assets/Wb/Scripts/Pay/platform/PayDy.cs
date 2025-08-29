#if DY_MINI_GAME
using UnityEngine;
using StarkSDKSpace;
using System.Collections.Generic;
using System;
using System.Collections;
using StarkSDKSpace.UNBridgeLib.LitJson;
using Wb.Extend;

namespace Wb
{
    public class PayDy : PayBase
    {
        private PayParam _payParam = null;
        private const string Tag = "PAY";
        private Dictionary<string, long> _payedDic = new Dictionary<string, long>();
        private const string KeyName = "timestamp_dictionary";
        private int count = 0;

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
        public class Param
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

            public Param()
            {
            }

            public Param(string payId, string orderId, int price, string payDesc, string giftId, string giftType,
                string levelId, string tokenType, string userData)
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

        private bool isAutoConsumer = true; //自动消单开关，默认由sdk自动消单

        public override void init()
        {
            if (CanIUse.StarkPayService.PayModuleInit) // 有版本需求
            {
                //初始化支付接口，减少支付时卡顿时间
                Log.Debug(Tag, "初始化StarkSDK PayModuleInit支付接口，减少支付时卡顿时间");
                StarkSDK.API.GetStarkPayService().PayModuleInit();
            }
            // 加载已发奖订单
            Log.Debug(Tag, "加载本地已发奖订单数据 LoadDataFromLocal");
            LoadDataFromLocal();
        }
        
        // ReSharper disable Unity.PerformanceAnalysis
        /// <summary>
        /// 获取订单id
        /// </summary>
        /// <param name="custom">自定义数据</param>
        /// <param name="payId">计费点id</param>
        /// <param name="payPrice">价格</param>
        /// <param name="payDesc">描述</param>
        /// <param name="userId">用户账号</param>
        public override void GetTradeOrderId(string userId, string custom, string payId, string payPrice, string payDesc)
        {
            var channel = Wb.Extend.WbPlayerPrefs.GetString("customChannel", "");
            var systemInfo = CoreManager.Instance.GetSystemInfo();
            var query = ToolManager.Instance.GetDnsdkQuery();
            var payType = "118";
            if (systemInfo.platform.Contains("ios") || systemInfo.platform.Contains("iOS") || Application.platform == RuntimePlatform.WindowsEditor)
            {
                payType = "120";
            }
            var dic = new Dictionary<string, string>
            {
                { "appid", Data.appid },
                { "buy_id", channel },
                { "chaid", "h5_" + Data.provider },
                { "deviceId", Data.openid },
                { "userId", userId.Length > 0 ? userId : Data.openid },
                { "custom", custom },
                { "model", systemInfo.model.Trim() },
                { "isNewUser", CoreManager.Instance.IsNewUser() ? "1" : "0" },
                { "payDesc", payDesc },
                { "payId", payId },
                { "payPrice", payPrice },
                { "payType", payType },
                { "query", query },
                { "prjid", "" + Data.appid },
                { "version", "" + CoreManager.Instance.GetVerName() },
                { "timestamp", "" + TimeUtils.GetCurrentTimeMs() }
            };
            var md5Str = ToolManager.Instance.GenSign(Data.appKey, dic);
            dic.Add("sign", md5Str);
            var json = ToolManager.Instance.DictionaryToJson(dic);

            Log.Debug(Tag, "GetTradeOrderId json: " + json);
            ToolManager.Instance.HttpRequest(MiniDY.Url.Generate, "value=" + ToolManager.Instance.Base64Encode(json),
                response =>
                {
                    Log.Debug(Tag, "GetTradeOrderId response: " + response);
                    Wb.LitJson.JsonData jsonData = Wb.LitJson.JsonMapper.ToObject(response);
                    if (jsonData.ContainsKey("code") && jsonData["code"].ToString() == "200")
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
                    Log.Debug(Tag, "GetTradeOrderId errMsg: " + errMsg);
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
                { "appid", Data.appid },
                { "transactionId", orderId },
                { "timestamp", "" + TimeUtils.GetCurrentTimeMs() }
            };
            var md5str = ToolManager.Instance.GenSign(Data.appKey, dic);
            dic.Add("sign", md5str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            Log.Debug(Tag, "ConsumeOrder json: " + json);
            ToolManager.Instance.HttpRequest(MiniDY.Url.Consume, "value=" + ToolManager.Instance.Base64Encode(json),
                response =>
                {
                    Wb.LitJson.JsonData jsonData = Wb.LitJson.JsonMapper.ToObject(response);
                    if (jsonData.ContainsKey("code") && jsonData["code"].ToString() == "200")
                    {
                        PayManager.Instance.OrderCheckCallBack("1#consume#" + response);
                    }
                    else
                    {
                        PayManager.Instance.OrderCheckCallBack("0#consume#" + response);
                    }

                    RemoveLocalOrder(orderId);
                },
                errMsg => { PayManager.Instance.OrderCheckCallBack("-1#consume#" + errMsg); }
            );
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
                ["nonceStr"] = ToolManager.Instance.GetRandomString(25),
                ["timestamp"] = "" + TimeUtils.GetCurrentTimeMs()
            };
            var md5str = ToolManager.Instance.GenSign(Data.appKey, dic);
            dic.Add("sign", md5str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            Log.Debug(Tag, "QueryOrder json: " + json);
            ToolManager.Instance.HttpRequest(MiniDY.Url.Query, "value=" + ToolManager.Instance.Base64Encode(json),
                response =>
                {
                    //服务器有返回就移除定时器
                    Extend.TimerTask.RemoveTaskByTarget("query_order");
                    Wb.LitJson.JsonData jsonData = Wb.LitJson.JsonMapper.ToObject(response);
                    if (jsonData.ContainsKey("code") && jsonData["code"].ToString() == "200")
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
                    Log.Debug(Tag, "QueryOrder errMsg: " + errMsg);
                    if (Extend.TimerTask.HaveTargetTask("query_order"))
                    {
                        Log.Debug(Tag, "已存在 query_order 定时器不需要再创建");
                    }
                    else
                    {
                        //启动定时器，延时3s再次请求,循环请求15次服务器有返回则停止定时器
                        Extend.TimerTask.AddTask(3, (rTimes) =>
                            {
                                if (rTimes <= 0)
                                {
                                    //定时器循环次数达到上限
                                    Log.Debug(Tag, "QueryOrder 定时器循环次数达到上限，停止请求");
                                    Extend.TimerTask.RemoveTaskByTarget("query_order");
                                    PayManager.Instance.OrderCheckCallBack(String.Format("{0}#query#{1}", -1, errMsg));
                                }
                                else
                                {
                                    //网络原因失败，再次请求
                                    Log.Debug(Tag, "QueryOrder 网络原因失败，再次请求");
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
                { "appid", Data.appid },
                { "deviceId", Data.openid },
                { "timestamp", "" + TimeUtils.GetCurrentTimeMs() }
            };
            var md5str = ToolManager.Instance.GenSign(Data.appKey, dic);
            dic.Add("sign", md5str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            Log.Debug(Tag, "GetLostOrder json: " + json);
            ToolManager.Instance.HttpRequest(MiniDY.Url.Shipped, "value=" + ToolManager.Instance.Base64Encode(json),
                response =>
                {
                    Wb.LitJson.JsonData jsonData = Wb.LitJson.JsonMapper.ToObject(response);
                    if (jsonData.ContainsKey("code") && jsonData["code"].ToString() == "200")
                    {
                        PayManager.Instance.OrderCheckCallBack("1#shipped#" + response);
                    }
                    else
                    {
                        PayManager.Instance.OrderCheckCallBack("0#shipped#" + response);
                    }
                },
                errMsg => { PayManager.Instance.OrderCheckCallBack("-1#shipped#" + errMsg); }
            );
        }

        /// <summary>
        /// 保存订单id到本地
        /// </summary>
        /// <param name="payParam">订单信息</param>
        private void SaveOrderToLocal(PayParam payParam)
        {
            Wb.LitJson.JsonData local = null;
            string json = Wb.Extend.WbPlayerPrefs.GetString("wb_pay_params", "");
            if (json.Length == 0 || json.Equals("{}"))
            {
                local = new Wb.LitJson.JsonData
                {
                    [payParam.OrderId] = payParam.ToJson()
                };
            }
            else
            {
                local = Wb.LitJson.JsonMapper.ToObject(json);
                local[payParam.OrderId] = payParam.ToJson();
            }

            Debug.Log("DNSDK: SaveOrderToLocal wb_pay_params local.ToJson(): " + local.ToJson());
            Wb.Extend.WbPlayerPrefs.SetString("wb_pay_params", local.ToJson());
            Wb.Extend.WbPlayerPrefs.Save();
        }

        /// <summary>
        /// 删除本地订单id
        /// </summary>
        /// <param name="orderId"></param>
        private void RemoveLocalOrder(string orderId)
        {
            string json = Wb.Extend.WbPlayerPrefs.GetString("wb_pay_params", "");
            Log.Debug(Tag, "wb_pay_params RemoveLocalOrder json: " + json);
            if (json.Length == 0) return;
            Wb.LitJson.JsonData local = Wb.LitJson.JsonMapper.ToObject(json);
            if (local.ContainsKey(orderId))
            {
                local.Remove(orderId);
            }

            Log.Debug(Tag, "RemoveLocalOrder wb_pay_params ToJson: " + local.ToJson());
            Wb.Extend.WbPlayerPrefs.SetString("wb_pay_params", local.ToJson());
            Wb.Extend.WbPlayerPrefs.Save();
        }

        /// <summary>
        /// 获取未发货订单列表
        /// </summary>
        private void Get_Lost_Order(Action<int, string> callback)
        {
            var dic = new Dictionary<string, string>
            {
                { "appid", Data.appid },
                { "deviceId", Data.openid },
                { "timestamp", "" + TimeUtils.GetCurrentTimeMs() }
            };
            var md5str = ToolManager.Instance.GenSign(Data.appKey, dic);
            dic.Add("sign", md5str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            Log.Debug(Tag, "GetLostOrder json: " + json);
            ToolManager.Instance.HttpRequest(MiniDY.Url.Shipped, "value=" + ToolManager.Instance.Base64Encode(json),
                response =>
                {
                    Wb.LitJson.JsonData jsonData = Wb.LitJson.JsonMapper.ToObject(response);
                    if (jsonData.ContainsKey("code") && jsonData["code"].ToString() == "200")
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

        private void Consume_Order(string orderId, string timeTag, Action<int, string> callback = null)
        {
            if (orderId != null && orderId.Length <= 0)
            {
                Log.Debug(Tag, "消耗订单orderId为空！");
                Extend.TimerTask.RemoveTaskByTarget(timeTag);
                return;
            }

            var dic = new Dictionary<string, string>
            {
                { "appid", Data.appid },
                { "transactionId", orderId },
                { "timestamp", "" + TimeUtils.GetCurrentTimeMs() }
            };
            var md5str = ToolManager.Instance.GenSign(Data.appKey, dic);
            dic.Add("sign", md5str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            Log.Debug(Tag, "ConsumeOrder json: " + json);
            ToolManager.Instance.HttpRequest(MiniDY.Url.Consume, "value=" + ToolManager.Instance.Base64Encode(json),
                response =>
                {
                    Wb.LitJson.JsonData jsonData = Wb.LitJson.JsonMapper.ToObject(response);
                    if (jsonData.ContainsKey("code") && jsonData["code"].ToString() == "200")
                    {
                        callback?.Invoke(1, response);
                    }
                    else
                    {
                        callback?.Invoke(0, response);
                        RemoveLocalOrder(orderId);
                    }

                    Extend.TimerTask.RemoveTaskByTarget(timeTag);
                },
                errMsg =>
                {
                    Extend.TimerTask.RemoveTaskByTarget(timeTag);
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
                ["nonceStr"] = ToolManager.Instance.GetRandomString(25),
                ["timestamp"] = "" + TimeUtils.GetCurrentTimeMs()
            };
            var md5str = ToolManager.Instance.GenSign(Data.appKey, dic);
            dic.Add("sign", md5str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            Log.Debug(Tag, " Query_Order json: " + json);
            ToolManager.Instance.HttpRequest(MiniDY.Url.Query, "value=" + ToolManager.Instance.Base64Encode(json),
                response =>
                {
                    AndroidUIManager.HideProgressPopup();
                    TimerTask.RemoveTaskByTarget("Pay_Query_Order");
                    Log.Debug(Tag, "Query_Order response: " + response);
                    //服务器有返回就移除定时器
                    TimerTask.RemoveTaskByTarget("query_order");
                    var jsonData = Wb.LitJson.JsonMapper.ToObject(response);
                    if (jsonData.ContainsKey("code") 
                        && jsonData["code"].ToString() == "200" 
                        && jsonData["tradeState"].ToString() == "SUCCESS" 
                        // && jsonData["isConsume"].ToString() == "false"
                        )
                    {
                        //内购统计支付结果上报
                        TjManager.Instance.TjPayCharge(orderId, 1, 0);
                        //支付成功；回调到游戏
                        PayManager.Instance.PayCheckCallBack(payId + "#Paysuccess#" + userData + "#" + orderId);
                        //移除本地订单记录
                        RemoveLocalOrder(orderId);
                    }
                    else
                    {
                        if (-2 == errCode)
                        {
                            //内购统计支付结果上报
                            TjManager.Instance.TjPayCharge(orderId, 3, 0);
                            //支付取消
                            PayManager.Instance.PayCheckCallBack(payId + "#Paycancel#" + userData + "#" + orderId);
                        }
                        else
                        {
                            //内购统计支付结果上报
                            TjManager.Instance.TjPayCharge(orderId, 2, 0);
                            //查询订单后回调到游戏
                            PayManager.Instance.PayCheckCallBack(payId + "#Payfail#" + userData + "#" + orderId);
                        }

                        //移除本地订单记录
                        RemoveLocalOrder(orderId);
                    }
                },
                errMsg =>
                {
                    TimerTask.RemoveTaskByTarget("Pay_Query_Order");
                    //网络原因失败
                    Log.Debug(Tag, "Query_Order errMsg: " + errMsg);
                    if (TimerTask.HaveTargetTask("query_order"))
                    {
                        Log.Debug(Tag, "Query_Order 已存在 query_order 定时器不需要再创建");
                    }
                    else
                    {
                        
                        //启动定时器，延时3s再次请求,循环请求5次服务器有返回则停止定时器
                        TimerTask.AddTask(3, (rTimes) =>
                            {
                                count++;
                                if (count >= 5)
                                {
                                    AndroidUIManager.HideProgressPopup();
                                    //定时器循环次数达到上限
                                    Log.Debug(Tag, "Query_Order 定时器循环次数达到上限，停止请求");
                                    TimerTask.RemoveTaskByTarget("query_order");
                                    //网络原因导致查询失败，将结果通知游戏。由游戏进一步处理
                                    PayManager.Instance.PayCheckCallBack(payId + "#PayNetError#" + userData + "#" + orderId);
                                }
                                else
                                {
                                    //网络原因失败，再次请求
                                    Log.Debug(Tag, "Query_Order 网络原因失败，再次请求");
                                    Query_Order(orderId, payId, userData, null, errCode);
                                }
                            },
                            "query_order");
                    }
                }
            );
        }

        /// <summary>
        /// 查询补单
        /// </summary>
        private void CheckOrderIds()
        {
            Get_Lost_Order((ret, info) =>
            {
                Log.Debug(Tag, "CheckOrderIds 请求返回 ret = " + ret + ", info = " + info);
                // ret = 1;
                // info = "{\"code\":\"200\",\"retMsg\":\"查询成功\",\"deviceId\":\"862341032133261\",\"list\":[{\"orderid\":\"20150806125346a\",\"expireTime\":\"1574748243\",\"tradeState\":\"SUCCESS\",\"payDesc\":\"新手礼包\",\"payId\":\"1\",\"payPrice\":\"100\",\"payType\":\"103\",\"isConsume\":\"false\"},{\"orderid\":\"20150806125346b\",\"expireTime\":\"1574748243\",\"tradeState\":\"SUCCESS\",\"payDesc\":\"新手礼包\",\"payId\":\"1\",\"payPrice\":\"100\",\"payType\":\"103\",\"isConsume\":\"false\"},{\"orderid\":\"20150806125346c\",\"expireTime\":\"1574748243\",\"tradeState\":\"SUCCESS\",\"payDesc\":\"新手礼包\",\"payId\":\"1\",\"payPrice\":\"100\",\"payType\":\"103\",\"isConsume\":\"false\"},{\"orderid\":\"20150806125346d\",\"expireTime\":\"1574748243\",\"tradeState\":\"SUCCESS\",\"payDesc\":\"新手礼包\",\"payId\":\"1\",\"payPrice\":\"100\",\"payType\":\"103\",\"isConsume\":\"false\"}],\"sign\":\"0CB01533B8C1EF103065174F50BCA001\"}";
                if (1 == ret)
                {
                    var lostOrders = JsonUtility.FromJson<LostOrders>(info);
                    if (lostOrders.list.Count > 0)
                    {
                        Log.Debug(Tag, "CheckOrderIds 请求数据返回有可补订单，开始补单逻辑~ lostOrders.list.Count = " + lostOrders.list.Count);
                        try
                        {
                            var json = Wb.Extend.WbPlayerPrefs.GetString("wb_pay_params", "");
                            Log.Debug(Tag, "CheckOrderIds 本地订单 json: " + json);
                            var local = Wb.LitJson.JsonMapper.ToObject(json);
                            if (json.Length <= 5 || json.Equals("{}"))
                            {
                                Log.Debug(Tag, "CheckOrderIds 本地没有数据使用请求到的数据处理");
                                for (var i = 0; i < lostOrders.list.Count; i++)
                                {
                                    
                                    var item = lostOrders.list[i];
                                    Log.Debug(Tag, "CheckOrderIds 本地没有数据使用请求到的数据处理, 补单订单orderid: " +  item.orderid);
                                    //更新本地数据
                                    SavePayInfo(item, 1, 1);
                                    //内购统计上报
                                    TjManager.Instance.TjPayCharge(item.orderid, 1, 1);
                                    PayManager.Instance.PayCheckCallBack(item.payId + "#Paysuccess##" + item.orderid);
                                }
                            }
                            else
                            {
                                var dic = (IDictionary)local;
                                for (var i = 0; i < lostOrders.list.Count; i++)
                                {
                                    var item = lostOrders.list[i];
                                    var userData = "";
                                    //使用本地订单获取userdata数据
                                    if (dic.Contains(item.orderid))
                                    {
                                        //请求订单补单
                                        var payParam = JsonUtility.FromJson<Param>(dic[item.orderid].ToString());
                                        userData = payParam.GetUserData();

                                        //内购统计上报
                                        TjManager.Instance.TjPayCharge(item.orderid, 1, 1);
                                        PayManager.Instance.PayCheckCallBack(item.payId + "#Paysuccess#" + userData + "#" + item.orderid);
                                        RemoveLocalOrder(item.orderid);
                                    }
                                    else
                                    {
                                        Log.Debug(Tag, "CheckOrderIds 本地不包含该笔订单 item.orderid: " + item.orderid);
                                        //内购统计上报
                                        TjManager.Instance.TjPayCharge(item.orderid, 1, 1);
                                        PayManager.Instance.PayCheckCallBack(item.payId + "#Paysuccess#" + userData + "#" + item.orderid);
                                    }
                                }
                            }
                        }
                        catch (Exception e)
                        {
                            Wb.Extend.WbPlayerPrefs.SetString("wb_pay_params", "{}");
                            Wb.Extend.WbPlayerPrefs.Save();
                            Log.Debug(Tag, "CheckOrderIds 本地订单数据不是json格式（直接使用请求到的数据处理），无法获取用户的userdata： " + e.ToString());
                            for (var i = 0; i < lostOrders.list.Count; i++)
                            {
                                var item = lostOrders.list[i];
                                //更新本地数据
                                SavePayInfo(item, 1, 1);
                                //内购统计上报
                                TjManager.Instance.TjPayCharge(item.orderid, 1, 1);
                                PayManager.Instance.PayCheckCallBack(item.payId + "#Paysuccess##" + item.orderid);
                            }
                        }
                    }
                    else
                    {
                        Log.Debug(Tag, "CheckOrderIds 请求补单列表为空，根据本地数据补单 ~");
                        var json = Wb.Extend.WbPlayerPrefs.GetString("wb_pay_params", "");
                        if (json.Length > 10)
                        {
                            Log.Debug(Tag, "CheckOrderIds 请求补单列表为空，开始处理本地订单数据 json: " + json);
                            try
                            {
                                var local = Wb.LitJson.JsonMapper.ToObject(json);
                                var dic = local as IDictionary;
                                foreach (string key in dic.Keys)
                                {
                                    Log.Debug(Tag, "CheckOrderIds 将本地缓存的订单上报 orderid = " + key);
                                    //内购统计上报
                                    TjManager.Instance.TjPayCharge(key, 2, 1);
                                    RemoveLocalOrder(key);
                                }
                            }
                            catch (Exception e)
                            {
                                Wb.Extend.WbPlayerPrefs.SetString("wb_pay_params", "{}");
                                Wb.Extend.WbPlayerPrefs.Save();
                                Log.Debug(Tag, "CheckOrderIds 订单数据不是json格式，无法获取用户的userdata " + e);
                            }
                        }
                        else
                        {
                            Log.Debug(Tag, "CheckOrderIds 请求补单列表为空，本地没有订单数据 ~");
                        }

                        Wb.Extend.WbPlayerPrefs.SetString("wb_pay_params", ""); // 清空本地订单记录
                        Wb.Extend.WbPlayerPrefs.Save();
                    }
                }
                else if (-1 == ret)
                {
                    //网络错误
                    Log.Debug(Tag, "支付消耗订单网络原因导致的错误，需要重新查询后处理! ");
                }
                else
                {
                    Log.Debug(Tag, "CheckOrderIds 服务器返回失败，暂不处理");
                }
            });
        }

        /// <summary>
        /// 支付
        /// </summary>
        /// <param name="payParam"></param>
        public override void MiniPay(PayParam payParam)
        {
            if (string.IsNullOrEmpty(Data.openid))
            {
                Log.Error("Error", "=============== sdk还未初始化完成，调用时机过早会导致数据异常 ===============");
            }
            
            count = 0;
            AndroidUIManager.ShowProgressPopup("支付中...");
            PayManager.Instance.GetTradeOrderId(payParam.UserId, payParam.Custom, "" + payParam.PayId, "" + payParam.Price, payParam.PayDesc, 
                (ret, info) =>
                {
                    AndroidUIManager.HideProgressPopup();
                    if (ret == 1) 
                    {
                        //获取订单成功
                        var jsonData = Wb.LitJson.JsonMapper.ToObject(info);
                        var orderId = jsonData["transactionId"].ToString();
                        TjManager.Instance.TjPayPurchase(orderId, payParam.PayId, payParam.Price, payParam.GiftId, payParam.GiftType, payParam.LevelId, payParam.TokenType, payParam.Custom, payParam.PayPush);
                        payParam.OrderId = orderId;
                        //保存订单id到本地
                        SaveOrderToLocal(payParam);
                        //初始化支付参数
                        var cpExtra = new Wb.LitJson.JsonData
                        {
                            ["appid"] = Data.appid,
                            ["userdata"] = payParam.Custom,
                            ["openid"] = Data.openid,
                            ["payname"] = payParam.PayId,
                            ["channel"] = Data.channel
                        };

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
                            ["buyQuantity"] = payParam.Price / Wb.Data.payRate,
                            ["zoneId"] = 1,
                            //游戏开发者自定义的唯一订单号，订单支付成功后通过服务端支付结果回调回传
                            ["customId"] = orderId,
                            //用户自定义额外信息,支付结果回调信息包含此字段， 基础库版本低于1.55.0没有此字段
                            ["extraInfo"] = cpExtra.ToJson()
                        };
                        var platform = CoreManager.Instance.GetSystemInfo().platform;
                        _payParam = payParam;
                        _payParam.OrderId = orderId;
                        if (CanIUse.StarkPayService.RequestGamePayment && (platform.Contains("android") || platform.Contains("Android")))
                        {
                            StarkSDK.API.GetStarkPayService().RequestGamePayment(orderInfoParams,
                                () =>
                                {
                                    Log.Debug(Tag, "支付成功 orderId: " + orderId);
                                    var payId = _payParam.PayId;
                                    var custom = _payParam.Custom;
                                    var errCode = _payParam.ErrCode;
                                    Log.Debug(Tag, "正常支付查询订单~ payParam: " + _payParam.ToJson());
                                    TimerTask.RemoveTaskByTarget("Pay_Query_Order");
                                    Log.Debug(Tag, "2s后查询订单");
                                    TimerTask.AddTask(2, (rTimes) =>
                                    {
                                        count++;
                                        //支付成功后查询订单状态
                                        Query_Order(orderId, "" + payId, custom, null, errCode);
                                        _payParam = null;
                                    }, "Pay_Query_Order");
                                },
                                (errCode, errMsg) =>
                                {
                                    Log.Debug(Tag, "支付失败 errCode: " + errCode + ", errMsg: " + errMsg + ", orderId: " + orderId);
                                    _payParam.ErrCode = errCode;
                                    var payId = _payParam.PayId;
                                    var custom = _payParam.Custom;
                                    Log.Debug(Tag, "正常支付查询订单~ payParam: " + _payParam.ToJson());
                                    TimerTask.RemoveTaskByTarget("Pay_Query_Order");
                                    Log.Debug(Tag, "2s后查询订单");
                                    TimerTask.AddTask(2, (rTimes) =>
                                    {
                                        count++;
                                        //支付成功后查询订单状态
                                        Query_Order(orderId, "" + payId, custom, null, errCode);
                                        _payParam = null;
                                    }, "Pay_Query_Order");
                                }
                            );
                        }
                        else if (platform.Contains("ios") || platform.Contains("iOS") || Application.platform == RuntimePlatform.WindowsEditor)
                        {
                            var extraData = jsonData["extra_data"];
                            var dyIos = extraData["dyios"];
                            var orderUrl = dyIos["orderUrl"].ToString();
                            var sw = dyIos["switch"].ToString();
                            Log.Debug(Tag, "orderUrl: " + orderUrl + ", switch: " + sw);
                            if ("1".Equals(sw))
                            {
                                var isPay = true;
                                const string title = "下单成功";
                                const string tip = "支付链接已复制，请粘贴到微信搜索框或者聊天后点击支付！";
                                AndroidUIManager.ShowDialogPopup(title, tip, "确认", "取消", false, 
                                () =>
                                {
                                    Log.Debug(Tag, "ShowModal 确认按钮被点击 orderUrl: " + orderUrl);
                                    //AndroidUIManager.ShowToastLong("复制成功~");
                                }, 
                                () =>
                                {
                                    Log.Debug(Tag, "ShowModal 取消按钮被点击");
                                    _payParam = null;
                                    AndroidUIManager.ShowToastLong("取消支付");
                                    if (isPay)
                                    {
                                        //内购统计支付结果上报
                                        TjManager.Instance.TjPayCharge(orderId, 3, 0);
                                        // 支付取消
                                        PayManager.Instance.PayCheckCallBack(payParam.PayId + "#Paycancel#" + payParam.Custom + "#" + orderId);
                                        //移除本地订单记录
                                        RemoveLocalOrder(orderId);
                                    }
                                });
                                
                                StarkSDK.API.GetStarkClipboard().SetClipboardData(orderUrl, (b, s) =>
                                {
                                    Log.Debug(Tag, "抖小demo剪切板测试 status: " + b);
                                    Log.Debug(Tag, "抖小demo剪切板测试 msg: " + s);
                                    if (b)
                                    {
                                        Log.Debug(Tag, "支付链接 orderUrl: " + orderUrl);
                                        //AndroidUIManager.ShowToastLong("复制成功~");
                                    }
                                    else
                                    {
                                        isPay = false;
                                        _payParam = null;
                                        AndroidUIManager.ShowToastLong("支付失败");
                                        //内购统计支付结果上报
                                        TjManager.Instance.TjPayCharge(orderId, 2, 0);
                                        // 支付取消
                                        PayManager.Instance.PayCheckCallBack(payParam.PayId + "#Payfail#" + payParam.Custom + "#" + orderId);
                                        //移除本地订单记录
                                        RemoveLocalOrder(orderId);
                                    }
                                });
                            }
                            else if(CanIUse.OpenAwemeCustomerService)
                            {
                                var options = new JsonData
                                {
                                    ["currencyType"] = "CNY",
                                    ["buyQuantity"] = payParam.Price / Data.payRate,
                                    ["zoneId"] = "1",
                                    //游戏开发者自定义的唯一订单号，订单支付成功后通过服务端支付结果回调回传
                                    ["customId"] = orderId,
                                    //用户自定义额外信息,支付结果回调信息包含此字段， 基础库版本低于1.55.0没有此字段
                                    ["extraInfo"] = cpExtra.ToJson()
                                };

                                StarkSDK.API.OpenAwemeCustomerService(options,
                                    () =>
                                    {
                                        _payParam = payParam;
                                        _payParam.OrderId = orderId;
                                        Log.Debug(Tag, "打开客服页成功 success 支付参数为payParam：" + _payParam.ToJson());
                                    },
                                    (code, data) =>
                                    {
                                        _payParam = null;
                                        Log.Debug(Tag, "打开客服聊天页失败 code: " + code + ", msg: " + data + ", orderId = " + orderId + ", 支付参数为payParam：" + payParam.ToJson());
                                        AndroidUIManager.HideProgressPopup();
                                        if (-2 == code)
                                        {
                                            //内购统计支付结果上报
                                            TjManager.Instance.TjPayCharge(orderId, 3, 0);
                                            // 支付取消
                                            PayManager.Instance.PayCheckCallBack(payParam.PayId + "#Paycancel#" + payParam.Custom + "#" + orderId);
                                            //移除本地订单记录
                                            RemoveLocalOrder(orderId);
                                        }
                                        else
                                        {
                                            //内购统计支付结果上报
                                            TjManager.Instance.TjPayCharge(orderId, 2, 0);
                                            // 支付失败
                                            PayManager.Instance.PayCheckCallBack(payParam.PayId + "#Payfail#" + payParam.Custom + "#" + orderId);
                                            //移除本地订单记录
                                            RemoveLocalOrder(orderId);
                                        }
                                    });
                            }
                            else
                            {
                                _payParam = null;
                                Log.Debug(Tag, "ios 不支持支付~");
                                AndroidUIManager.HideProgressPopup();
                                _payParam = null;
                                TjManager.Instance.TjPayCharge(orderId, 2, 0);
                                PayManager.Instance.PayCheckCallBack(payParam.PayId + "#Payfail#" + payParam.Custom + "#" + orderId);
                                //移除本地订单记录
                                RemoveLocalOrder(orderId);
                            }
                        }
                        else
                        {
                            _payParam = null;
                            AndroidUIManager.HideProgressPopup();
                            // sc版本过低，不支持支付功能
                            Log.Debug(Tag, "sc版本过低，不支持支付功能，不支持RequestGamePayment接口调用");
                            TjManager.Instance.TjPayCharge(orderId, 2, 0);
                            PayManager.Instance.PayCheckCallBack(payParam.PayId + "#Payfail#" + payParam.Custom + "#" + orderId);
                            //移除本地订单记录
                            RemoveLocalOrder(orderId);
                        }
                    }
                    else
                    {
                        _payParam = null;
                        //获取订单失败
                        AndroidUIManager.HideProgressPopup();
                        //orderId获取失败
                        TjManager.Instance.TjPayPurchase("", payParam.PayId, payParam.Price, payParam.GiftId, payParam.GiftType, payParam.LevelId, payParam.TokenType, payParam.Custom, payParam.PayPush);
                        Log.Debug(Tag, "orderId 获取失败");
                        PayManager.Instance.PayCheckCallBack(payParam.PayId + "#Payfail#" + payParam.Custom + "#");
                    }
                });
        }

        private void RemovePayInfo(string orderId)
        {
            var json = Wb.Extend.WbPlayerPrefs.GetString("TjPay", "");
            if (json.Length == 0) return;
            var local = Wb.LitJson.JsonMapper.ToObject(json);
            if (local.ContainsKey(orderId))
            {
                local.Remove(orderId);
            }

            //遍历本地保存的数据，删除超过2天的数据
            foreach (var key in local.Keys)
            {
                var ele = local[key];
                var timestamp = TimeUtils.GetCurrentTimeMs();
                if (timestamp - long.Parse(ele["order_timestamp"].ToString()) > 2 * 24 * 60 * 60 * 1000)
                {
                    local.Remove(key);
                }
            }

            Wb.Extend.WbPlayerPrefs.SetString("TjPay", local.ToJson());
            Wb.Extend.WbPlayerPrefs.Save();
        }

        private void SavePayInfo(ListItem item, int payStatus, int isReplenish)
        {
            var payInfo = new Wb.LitJson.JsonData
            {
                ["pay_id"] = item.payId,
                ["order_id"] = item.orderid,
                ["gift_id"] = item.payId,
                ["gift_type"] = item.payType,
                ["gift_price"] = item.payPrice,
                ["level_id"] = "",
                ["token_type"] = "",
                ["user_data"] = "",
                ["charge_money"] = item.payPrice,
                ["pay_push"] = "",
                ["payment_status"] = payStatus,
                ["is_replenish"] = isReplenish,
                ["order_timestamp"] = TimeUtils.GetCurrentTimeMs()
            };

            if (item.orderid.Length > 0)
            {
                Wb.LitJson.JsonData local = null;
                var json = Wb.Extend.WbPlayerPrefs.GetString("TjPay", "");
                if (json.Length == 0 || json.Equals("{}"))
                {
                    local = new Wb.LitJson.JsonData
                    {
                        [item.orderid] = payInfo
                    };
                }
                else
                {
                    local = Wb.LitJson.JsonMapper.ToObject(json);
                    local[item.orderid] = payInfo;
                }
                Wb.Extend.WbPlayerPrefs.SetString("TjPay", local.ToJson());
                Wb.Extend.WbPlayerPrefs.Save();
            }
        }

        /// <summary>
        /// onShow 回调
        /// </summary>
        public override void OnShow(bool isRe)
        {
            Log.Debug(Tag, "OnShow执行~");
            if (_payParam != null)
            {
                var platform = CoreManager.Instance.GetSystemInfo().platform;
                if (!platform.Contains("ios") && !platform.Contains("iOS")) return;
                var orderId = _payParam.OrderId;
                var payId = _payParam.PayId;
                var custom = _payParam.Custom;
                var errCode = _payParam.ErrCode;
                Log.Debug(Tag, "OnShow执行，正常支付查询订单~ payParam: " + _payParam.ToJson());
                TimerTask.RemoveTaskByTarget("Pay_Query_Order");
                Log.Debug(Tag, "OnShow执行 2s后再查询订单");
                TimerTask.AddTask(2, (rTimes) =>
                {
                    count++;
                    //支付成功后查询订单状态
                    Query_Order(orderId, "" + payId, custom, null, errCode);
                    _payParam = null;
                }, "Pay_Query_Order");
            }
            else
            {
                if (!isRe) return;
                Log.Debug(Tag, "OnShow执行，触发补单逻辑~ ");
                // 触发补单流程
                CheckOrderIds();
            }
        }

        public override void TtConsumeOrder(string orderId, string timeTag)
        {
            Log.Debug(Tag, "执行消耗订单请求 ConsumeOrder orderId: " + orderId + ", timeTag: " + timeTag);
            if (orderId != null && orderId.Length <= 0)
            {
                Log.Debug(Tag, "消耗订单orderId为空！");
                TimerTask.RemoveTaskByTarget(orderId);
                return;
            }
            // 记录已发奖订单
            AddPayOrder(orderId);
            var dic = new Dictionary<string, string>
            {
                { "appid", Data.appid },
                { "transactionId", orderId },
                { "timestamp", "" + TimeUtils.GetCurrentTimeMs() }
            };
            var md5Str = ToolManager.Instance.GenSign(Data.appKey, dic);
            dic.Add("sign", md5Str);
            var json = ToolManager.Instance.DictionaryToJson(dic);
            Log.Debug(Tag, "执行消耗订单请求 ConsumeOrder json: " + json);
            ToolManager.Instance.HttpRequest(MiniDY.Url.Consume, "value=" + ToolManager.Instance.Base64Encode(json), response => {
                    Log.Debug(Tag, "执行消耗订单请求返回 ConsumeOrder response: " + response);
                    var jsonData = Wb.LitJson.JsonMapper.ToObject(response);
                    if (jsonData.ContainsKey("code") && jsonData["code"].ToString() == "200")
                    {
                        TimerTask.RemoveTaskByTarget(orderId);
                        RemoveLocalOrder(orderId);
                    }
                    else
                    {
                        TimerTask.RemoveTaskByTarget(orderId);
                        TimerTask.AddTask(3, (rTimes) => { Consume_Order(orderId, orderId); }, orderId);
                    }
                },
                errMsg =>
                {
                    Log.Debug(Tag, "执行消耗订单请求返回失败 ConsumeOrder errMsg: " + errMsg);
                    TimerTask.RemoveTaskByTarget(orderId);
                    TimerTask.AddTask(3, (rTimes) => { Consume_Order(orderId, orderId); }, orderId);
                }
            );
        }

        public override void ReplenishmentPayOrder()
        {
            if (string.IsNullOrEmpty(Data.openid))
            {
                Log.Error("Error", "=============== sdk还未初始化完成，调用时机过早会导致数据异常 ===============");
            }
            // Log.Debug(Tag, "补单 ReplenishmentPayOrder");
            CheckOrderIds();
        }
        
        /// <summary>
        /// 添加接口AddPayOrder(string orderid)
        /// </summary>
        /// <param name="orderId"></param>
        private void AddPayOrder(string orderId)
        {
            var timeStamp = GetTimeStamp();
            if (!_payedDic.ContainsKey(orderId))
            {
                _payedDic.Add(orderId, timeStamp); 
            }
            SaveDataToLocal();
            CheckExpiredData();
        }
        
        /// <summary>
        /// 判断payedDic中时间超过3天的数据，超过3天就删除
        /// </summary>
        private void CheckExpiredData()
        {
            var now = GetTimeStamp();
            var expiredList = new List<string>();
            foreach (var kvp in _payedDic)
            {
                if ((now - kvp.Value) > 259200) //259200秒=3天
                {
                    expiredList.Add(kvp.Key);
                }
            }
            foreach (var key in expiredList)
            {
                _payedDic.Remove(key);
            }
            SaveDataToLocal();
        }

        /// <summary>
        /// 将数据存储到本地
        /// </summary>
        private void SaveDataToLocal()
        {
            var data = "";
            foreach (var kvp in _payedDic)
            {
                data += kvp.Key.ToString() + "|" + kvp.Value + "\\";
            }
            Wb.Extend.WbPlayerPrefs.SetString(KeyName, data);
            Wb.Extend.WbPlayerPrefs.Save();
        }

        /// <summary>
        /// 首次使用本地数据初始化payedDic
        /// </summary>
        private void LoadDataFromLocal()
        {
            if (Wb.Extend.WbPlayerPrefs.HasKey(KeyName))
            {
                var data = Wb.Extend.WbPlayerPrefs.GetString(KeyName);
                Log.Debug(Tag, "LoadDataFromLocal 首次使用本地数据初始化 data: " + data);
                var lines = data.Split('\\');
                foreach (var line in lines)
                {
                    if (line == "") continue;
                    var arr = line.Split('|');
                    var key = arr[0];
                    if (!_payedDic.ContainsKey(key))
                    {
                        var ret = long.TryParse(arr[1], out long value);
                        if (ret)
                        {
                            Log.Debug(Tag, "LoadDataFromLocal 处理新数据 orderId：" + key);
                            _payedDic.Add(key, value);
                        }
                        else if (long.TryParse(key, out long v))
                        {
                            Log.Debug(Tag, "LoadDataFromLocal 处理旧数据 orderId：" + arr[1]);
                            _payedDic.Add(arr[1], v);
                        }
                        else
                        {
                            Log.Debug(Tag, "LoadDataFromLocal 数据处理失败清空本地数据");
                            Wb.Extend.WbPlayerPrefs.SetString(KeyName, "");
                            return;
                        }
                    }
                }
            }
        }
        
        /// <summary>
        /// 判断dic是否存在该value的接口
        /// </summary>
        /// <param name="value"></param>
        /// <returns></returns>
        public override bool ContainsOrder(string value)
        {
            return _payedDic.ContainsKey(value);
        }
        
        /// <summary>
        /// 判断dic是否存在该value的接口，存在时删除该值并更新保存到本地
        /// </summary>
        /// <param name="value"></param>
        private void RemoveByOeder(string value)
        {
            if (_payedDic.ContainsKey(value))
            {
                var keyList = new List<string>();
                foreach (var kvp in _payedDic)
                {
                    if (kvp.Key == value)
                    {
                        keyList.Add(kvp.Key);
                    }
                }
                foreach (var key in keyList)
                {
                    _payedDic.Remove(key);
                }
                SaveDataToLocal();
            }
        }

        /// <summary>
        /// 获取时间戳
        /// </summary>
        /// <returns></returns>
        private long GetTimeStamp()
        {
            var epoch = new DateTime(1970, 1, 1, 0, 0, 0, DateTimeKind.Utc);
            var ts = DateTime.UtcNow - epoch;
            return (long)ts.TotalSeconds;
        }
    }
}
#endif