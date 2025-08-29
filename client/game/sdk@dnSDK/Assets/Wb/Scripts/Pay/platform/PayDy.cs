#if DY_MINI_GAME
using UnityEngine;
using StarkSDKSpace;
using StarkSDKSpace.UNBridgeLib.LitJson;
using System.Collections.Generic;
using System;
using System.Collections;
using Wb.Extend;

namespace Wb
{
    public class PayDy : PayBase
    {
        private PayParam _payParam = null;
        private const string Tag = "PAY";
        private Dictionary<long, string> _payedDic = new Dictionary<long, string>();
        private const string KeyName = "timestamp_dictionary";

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
                StarkSDK.API.GetStarkPayService().PayModuleInit();
            }
            // 加载已发奖订单
            LoadDataFromLocal();
        }

        private string DictionaryToJson(Dictionary<string, string> dict)
        {
            if (dict.Count == 0)
            {
                return "{}";
            }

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

        // ReSharper disable Unity.PerformanceAnalysis
        /// <summary>
        /// 获取订单id
        /// </summary>
        /// <param name="custom">自定义数据</param>
        /// <param name="payId">计费点id</param>
        /// <param name="payPrice">价格</param>
        /// <param name="payDesc">描述</param>
        /// <param name="userId">用户账号</param>
        public override void GetTradeOrderId(string userId, string custom, string payId, string payPrice,
            string payDesc)
        {
            var channel = StarkSDK.API.PlayerPrefs.GetString("customChannel", "");
            var systemInfo = CoreManager.Instance.GetSystemInfo();
            var query = ToolManager.Instance.GetDnsdkQuery();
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
                { "payType", "118" },
                { "query", query },
                { "prjid", "" + Data.appid },
                { "version", "" + (CanIUse.GamePublishVersion ? StarkSDK.API.GamePublishVersion : "0.0.1") },
                { "timestamp", "" + TimeUtils.GetCurrentTimeMs() }
            };
            var md5Str = ToolManager.Instance.GenSign(Data.appKey, dic);
            dic.Add("sign", md5Str);
            if (query.Trim().Length > 0 && query.Contains("\""))
            {
                query = query.Replace("\"", "\\\"");
            }

            dic["query"] = query;
            var json = DictionaryToJson(dic);

            Log.Debug(Tag, "GetTradeOrderId json: " + json);
            ToolManager.Instance.HttpRequest(MiniDY.Url.Generate, "value=" + Base64Encode(json),
                response =>
                {
                    Log.Debug(Tag, "GetTradeOrderId response: " + response);
                    JsonData jsonData = JsonMapper.ToObject(response);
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
                    Log.Error(Tag, "GetTradeOrderId errMsg: " + errMsg);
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
            var json = DictionaryToJson(dic);
            Log.Debug(Tag, "ConsumeOrder json: " + json);
            ToolManager.Instance.HttpRequest(MiniDY.Url.Consume, "value=" + Base64Encode(json),
                response =>
                {
                    JsonData jsonData = JsonMapper.ToObject(response);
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
            Log.Debug(Tag, "QueryOrder json: " + json);
            ToolManager.Instance.HttpRequest(MiniDY.Url.Query, "value=" + Base64Encode(json),
                response =>
                {
                    //服务器有返回就移除定时器
                    Extend.TimerTask.RemoveTaskByTarget("query_order");
                    JsonData jsonData = JsonMapper.ToObject(response);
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
                    Log.Error(Tag, "QueryOrder errMsg: " + errMsg);
                    if (Extend.TimerTask.HaveTargetTask("query_order"))
                    {
                        Log.Error(Tag, "已存在 query_order 定时器不需要再创建");
                    }
                    else
                    {
                        //启动定时器，延时3s再次请求,循环请求15次服务器有返回则停止定时器
                        Extend.TimerTask.AddTask(3, (rTimes) =>
                            {
                                if (rTimes <= 0)
                                {
                                    //定时器循环次数达到上限
                                    Log.Error(Tag, "QueryOrder 定时器循环次数达到上限，停止请求");
                                    Extend.TimerTask.RemoveTaskByTarget("query_order");
                                    PayManager.Instance.OrderCheckCallBack(String.Format("{0}#query#{1}", -1, errMsg));
                                }
                                else
                                {
                                    //网络原因失败，再次请求
                                    Log.Error(Tag, "QueryOrder 网络原因失败，再次请求");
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
            var json = DictionaryToJson(dic);
            Log.Debug(Tag, "GetLostOrder json: " + json);
            ToolManager.Instance.HttpRequest(MiniDY.Url.Shipped, "value=" + Base64Encode(json),
                response =>
                {
                    JsonData jsonData = JsonMapper.ToObject(response);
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
            JsonData local = null;
            string json = StarkSDK.API.PlayerPrefs.GetString("wb_pay_params", "");
            if (json.Length == 0 || json.Equals("{}"))
            {
                local = new JsonData
                {
                    [payParam.OrderId] = payParam.ToJson()
                };
            }
            else
            {
                local = JsonMapper.ToObject(json);
                local[payParam.OrderId] = payParam.ToJson();
            }

            Debug.Log("DNSDK: SaveOrderToLocal wb_pay_params local.ToJson(): " + local.ToJson());
            StarkSDK.API.PlayerPrefs.SetString("wb_pay_params", local.ToJson());
            StarkSDK.API.PlayerPrefs.Save();
        }

        /// <summary>
        /// 删除本地订单id
        /// </summary>
        /// <param name="orderId"></param>
        private void RemoveLocalOrder(string orderId)
        {
            string json = StarkSDK.API.PlayerPrefs.GetString("wb_pay_params", "");
            Log.Debug(Tag, "wb_pay_params RemoveLocalOrder json: " + json);
            if (json.Length == 0) return;
            JsonData local = JsonMapper.ToObject(json);
            if (local.ContainsKey(orderId))
            {
                local.Remove(orderId);
            }

            Log.Debug(Tag, "RemoveLocalOrder wb_pay_params ToJson: " + local.ToJson());
            StarkSDK.API.PlayerPrefs.SetString("wb_pay_params", local.ToJson());
            StarkSDK.API.PlayerPrefs.Save();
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
            var json = DictionaryToJson(dic);
            Log.Debug(Tag, "GetLostOrder json: " + json);
            ToolManager.Instance.HttpRequest(MiniDY.Url.Shipped, "value=" + Base64Encode(json),
                response =>
                {
                    JsonData jsonData = JsonMapper.ToObject(response);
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
                Log.Error(Tag, "消耗订单orderId为空！");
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
            var json = DictionaryToJson(dic);
            Log.Debug(Tag, "ConsumeOrder json: " + json);
            ToolManager.Instance.HttpRequest(MiniDY.Url.Consume, "value=" + Base64Encode(json),
                response =>
                {
                    JsonData jsonData = JsonMapper.ToObject(response);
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
        private void Query_Order(string orderId, string payId, string userData, Action callBack = null,
            int errCode = 100)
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
            Log.Debug(Tag, " Query_Order json: " + json);
            ToolManager.Instance.HttpRequest(MiniDY.Url.Query, "value=" + Base64Encode(json),
                response =>
                {
                    AndroidUIManager.HideProgressPopup();
                    TimerTask.RemoveTaskByTarget("Pay_Query_Order");
                    Log.Debug(Tag, "Query_Order response: " + response);
                    //服务器有返回就移除定时器
                    TimerTask.RemoveTaskByTarget("query_order");
                    var jsonData = JsonMapper.ToObject(response);
                    if (jsonData.ContainsKey("code") && jsonData["code"].ToString() == "200" &&
                        jsonData["tradeState"].ToString() == "SUCCESS" && jsonData["isConsume"].ToString() == "false")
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
                        Log.Error(Tag, "Query_Order 已存在 query_order 定时器不需要再创建");
                    }
                    else
                    {
                        //启动定时器，延时3s再次请求,循环请求5次服务器有返回则停止定时器
                        TimerTask.AddTask(3, (rTimes) =>
                            {
                                if (rTimes <= 0)
                                {
                                    AndroidUIManager.HideProgressPopup();
                                    //定时器循环次数达到上限
                                    Log.Error(Tag, "Query_Order 定时器循环次数达到上限，停止请求");
                                    TimerTask.RemoveTaskByTarget("query_order");
                                    //网络原因导致查询失败，将结果通知游戏。由游戏进一步处理
                                    PayManager.Instance.PayCheckCallBack(payId + "#PayNetError#" + userData + "#" +
                                                                         orderId);
                                }
                                else
                                {
                                    //网络原因失败，再次请求
                                    Log.Error(Tag, "Query_Order 网络原因失败，再次请求");
                                    Query_Order(orderId, payId, userData, null, errCode);
                                }
                            },
                            "query_order",
                            5);
                    }
                }
            );
        }

        /// <summary>
        /// 查询补单
        /// </summary>
        private void CheckOrderIds(string orderId = null)
        {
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
                        try
                        {
                            var json = StarkSDK.API.PlayerPrefs.GetString("wb_pay_params", "");
                            Log.Debug(Tag, "DNSDK: CheckOrderIds 本地订单 json: " + json);
                            var local = JsonMapper.ToObject(json);
                            if (json.Length <= 5 || json.Equals("{}"))
                            {
                                Debug.LogFormat("DNSDK: CheckOrderIds 本地没有数据使用请求到的数据处理");
                                for (var i = 0; i < lostOrders.list.Count; i++)
                                {
                                    var item = lostOrders.list[i];
                                    if (orderId == item.orderid)
                                    {
                                        Log.Error(Tag, "触发了支付，补单时排除该订单 orderId: " + orderId);
                                    }
                                    else
                                    {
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
                                var dic = (IDictionary)local;
                                for (var i = 0; i < lostOrders.list.Count; i++)
                                {
                                    var item = lostOrders.list[i];
                                    var userData = "";
                                    //使用本地订单获取userdata数据
                                    if (dic.Contains(item.orderid))
                                    {
                                        Log.Error(Tag, "补单逻辑处理，本地包含该笔订单 orderId: " + orderId);
                                        if (orderId == item.orderid)
                                        {
                                            Log.Error(Tag, "触发了支付，补单时排除该订单 orderId: " + orderId);
                                        }
                                        else
                                        {
                                            //请求订单补单
                                            var payParam = JsonUtility.FromJson<Param>(dic[item.orderid].ToString());
                                            userData = payParam.GetUserData();

                                            //内购统计上报
                                            TjManager.Instance.TjPayCharge(item.orderid, 1, 1);
                                            PayManager.Instance.PayCheckCallBack(item.payId + "#Paysuccess#" + userData + "#" + item.orderid);
                                            RemoveLocalOrder(item.orderid);
                                        }
                                    }
                                    else
                                    {
                                        Log.Error(Tag, "补单逻辑处理，本地不包含该笔订单 orderId: " + orderId);
                                        //内购统计上报
                                        TjManager.Instance.TjPayCharge(item.orderid, 1, 1);
                                        PayManager.Instance.PayCheckCallBack(item.payId + "#Paysuccess#" + userData + "#" + item.orderid);
                                    }
                                }
                            }
                        }
                        catch (Exception e)
                        {
                            StarkSDK.API.PlayerPrefs.SetString("wb_pay_params", "{}");
                            StarkSDK.API.PlayerPrefs.Save();
                            Log.Debug(Tag,
                                "CheckOrderIds 本地订单数据不是json格式（直接使用请求到的数据处理），无法获取用户的userdata： " + e.ToString());
                            for (var i = 0; i < lostOrders.list.Count; i++)
                            {
                                var item = lostOrders.list[i];
                                if (orderId == item.orderid)
                                {
                                    Log.Debug(Tag, "触发了支付，补单时排除该订单 orderId: " + orderId);
                                }
                                else
                                {
                                    //更新本地数据
                                    SavePayInfo(item, 1, 1);
                                    //内购统计上报
                                    TjManager.Instance.TjPayCharge(item.orderid, 1, 1);
                                    PayManager.Instance.PayCheckCallBack(item.payId + "#Paysuccess##" + item.orderid);
                                }
                            }
                        }
                    }
                    else
                    {
                        Log.Debug(Tag, "CheckOrderIds 请求补单列表为空，根据本地数据补单 ~");
                        var json = StarkSDK.API.PlayerPrefs.GetString("wb_pay_params", "");
                        if (json.Length > 5 && !json.Equals("{}"))
                        {
                            Log.Debug(Tag, "CheckOrderIds 请求补单列表为空，开始处理本地订单数据 json: " + json);
                            try
                            {
                                var local = JsonMapper.ToObject(json);
                                var dic = local as IDictionary;
                                foreach (string key in dic.Keys)
                                {
                                    if (orderId == key)
                                    {
                                        Log.Debug(Tag, "触发了支付，补单时排除该订单 orderId: " + orderId);
                                    }
                                    else
                                    {
                                        Log.Debug(Tag, "CheckOrderIds 将本地缓存的订单上报 orderid = " + key);
                                        //内购统计上报
                                        TjManager.Instance.TjPayCharge(key, 2, 1);
                                        RemoveLocalOrder(key);
                                    }
                                }
                            }
                            catch (Exception e)
                            {
                                Log.Debug(Tag, "CheckOrderIds 订单数据不是json格式，无法获取用户的userdata " + e.ToString());
                            }
                        }
                        else
                        {
                            Log.Debug(Tag, "CheckOrderIds 请求补单列表为空，本地没有订单数据 ~");
                        }

                        StarkSDK.API.PlayerPrefs.SetString("wb_pay_params", ""); // 清空本地订单记录
                        StarkSDK.API.PlayerPrefs.Save();
                    }
                }
                else if (-1 == ret)
                {
                    //网络错误
                    Log.Error(Tag, "支付消耗订单网络原因导致的错误，需要重新查询后处理! ");
                }
                else
                {
                    //收到服务器返回，移除定时器
                    Extend.TimerTask.RemoveTaskByTarget("CheckOrderIds");
                    Log.Error(Tag, "CheckOrderIds 服务器返回失败，暂不处理");
                }
            });
        }

        /// <summary>
        /// 支付
        /// </summary>
        /// <param name="payParam"></param>
        public override void MiniPay(PayParam payParam)
        {
            AndroidUIManager.ShowProgressPopup("支付中...");
            PayManager.Instance.GetTradeOrderId(payParam.UserId, payParam.Custom, "" + payParam.PayId,
                "" + payParam.Price, payParam.PayDesc,
                (ret, info) =>
                {
                    AndroidUIManager.HideProgressPopup();
                    if (ret == 1)
                    {
                        var jsonData = JsonMapper.ToObject(info);
                        var orderId = jsonData["transactionId"].ToString();
                        TjManager.Instance.TjPayPurchase(orderId, payParam.PayId, payParam.Price, payParam.GiftId, payParam.GiftType, payParam.LevelId, payParam.TokenType, payParam.Custom, payParam.PayPush);
                        payParam.OrderId = orderId;
                        //保存订单id到本地
                        SaveOrderToLocal(payParam);
                        //初始化支付参数
                        var cpExtra = new JsonData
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
                                    AndroidUIManager.ShowProgressPopup("支付中...");
                                    Log.Error(Tag, "支付成功");
                                    var payId = _payParam.PayId;
                                    var custom = _payParam.Custom;
                                    var errCode = _payParam.ErrCode;
                                    Log.Error(Tag, "正常支付查询订单~ payParam: " + _payParam.ToJson());
                                    TimerTask.RemoveTaskByTarget("Pay_Query_Order");
                                    Log.Error(Tag, "2s后查询订单");
                                    TimerTask.AddTask(2, (rTimes) =>
                                    {
                                        //支付成功后查询订单状态
                                        Query_Order(orderId, "" + payId, custom, null, errCode);
                                        _payParam = null;
                                    }, "Pay_Query_Order");
                                },
                                (errCode, errMsg) =>
                                {
                                    Log.Error(Tag, "支付失败 errCode: " + errCode + ", errMsg: " + errMsg);
                                    _payParam.ErrCode = errCode;
                                    AndroidUIManager.ShowProgressPopup("支付中...");
                                    var payId = _payParam.PayId;
                                    var custom = _payParam.Custom;
                                    Log.Error(Tag, "正常支付查询订单~ payParam: " + _payParam.ToJson());
                                    TimerTask.RemoveTaskByTarget("Pay_Query_Order");
                                    Log.Error(Tag, "2s后查询订单");
                                    TimerTask.AddTask(2, (rTimes) =>
                                    {
                                        //支付成功后查询订单状态
                                        Query_Order(orderId, "" + payId, custom, null, errCode);
                                        _payParam = null;
                                    }, "Pay_Query_Order");
                                }
                            );
                        }
                        else if (CanIUse.OpenAwemeCustomerService && (platform.Contains("ios") || platform.Contains("iOS")))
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
                                    Log.Error(Tag, "打开客服页成功 success 支付参数为payParam：" + _payParam.ToJson());
                                },
                                (code, data) =>
                                {
                                    // 拉起客服失败OnShow中不触发查询订单逻辑
                                    _payParam = payParam;
                                    _payParam.ErrCode = code;
                                    _payParam.OrderId = orderId;
                                    Log.Error(Tag, "打开客服聊天页回调，参数为是否成功，true表示成功，false表示失败 code: " + code + ", data: " + data);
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
                                    _payParam = null;
                                });
                        }
                        else
                        {
                            // sc版本过低，不支持支付功能
                            Log.Error(Tag, "sc版本过低，不支持支付功能，不支持RequestGamePayment接口调用");
                            _payParam = null;
                            TjManager.Instance.TjPayCharge(orderId, 2, 0);
                            PayManager.Instance.PayCheckCallBack(payParam.PayId + "#Payfail#" + payParam.Custom + "#" + orderId);
                        }
                    }
                    else
                    {
                        _payParam = null;
                        //orderId获取失败
                        TjManager.Instance.TjPayPurchase("", payParam.PayId, payParam.Price, payParam.GiftId, payParam.GiftType, payParam.LevelId, payParam.TokenType, payParam.Custom, payParam.PayPush);
                        Log.Error(Tag, "orderId 获取失败");
                        PayManager.Instance.PayCheckCallBack(payParam.PayId + "#Payfail#" + payParam.Custom + "#");
                    }
                });
        }

        private void RemovePayInfo(string orderId)
        {
            var json = StarkSDK.API.PlayerPrefs.GetString("TjPay", "");
            if (json.Length == 0) return;
            var local = JsonMapper.ToObject(json);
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

            StarkSDK.API.PlayerPrefs.SetString("TjPay", local.ToJson());
            StarkSDK.API.PlayerPrefs.Save();
        }

        private void SavePayInfo(ListItem item, int payStatus, int isReplenish)
        {
            var payInfo = new JsonData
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
                JsonData local = null;
                var json = StarkSDK.API.PlayerPrefs.GetString("TjPay", "");
                if (json.Length == 0 || json.Equals("{}"))
                {
                    local = new JsonData
                    {
                        [item.orderid] = payInfo
                    };
                }
                else
                {
                    local = JsonMapper.ToObject(json);
                    local[item.orderid] = payInfo;
                }
                StarkSDK.API.PlayerPrefs.SetString("TjPay", local.ToJson());
                StarkSDK.API.PlayerPrefs.Save();
            }
        }

        /// <summary>
        /// onShow 回调
        /// </summary>
        public override void OnShow(bool isRe)
        {
            Log.Error(Tag, "OnShow执行~");
            if (_payParam != null)
            {
                var platform = CoreManager.Instance.GetSystemInfo().platform;
                if (!platform.Contains("ios") && !platform.Contains("iOS")) return;
                var orderId = _payParam.OrderId;
                var payId = _payParam.PayId;
                var custom = _payParam.Custom;
                var errCode = _payParam.ErrCode;
                Log.Error(Tag, "OnShow执行，正常支付查询订单~ payParam: " + _payParam.ToJson());
                TimerTask.RemoveTaskByTarget("Pay_Query_Order");
                Log.Error(Tag, "OnShow执行 2s后再查询订单");
                TimerTask.AddTask(2, (rTimes) =>
                {
                    //支付成功后查询订单状态
                    Query_Order(orderId, "" + payId, custom, null, errCode);
                    _payParam = null;
                }, "Pay_Query_Order");
            }
            else
            {
                if (!isRe) return;
                Log.Error(Tag, "OnShow执行，触发补单逻辑~ ");
                // 触发补单流程
                CheckOrderIds();
            }
        }

        public override void TtConsumeOrder(string orderId, string timeTag)
        {
            if (orderId != null && orderId.Length <= 0)
            {
                Log.Error(Tag, "消耗订单orderId为空！");
                TimerTask.RemoveTaskByTarget(timeTag);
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
            var json = DictionaryToJson(dic);
            Log.Debug(Tag, "ConsumeOrder json: " + json);
            ToolManager.Instance.HttpRequest(MiniDY.Url.Consume, "value=" + Base64Encode(json),
                response =>
                {
                    var jsonData = JsonMapper.ToObject(response);
                    if (jsonData.ContainsKey("code") && jsonData["code"].ToString() == "200")
                    {
                        TimerTask.RemoveTaskByTarget(timeTag);
                        RemoveLocalOrder(orderId);
                    }
                    else
                    {
                        TimerTask.RemoveTaskByTarget(timeTag);
                        var tarTag = "" + TimeUtils.GetCurrentTimeMs();
                        TimerTask.AddTask(3, (rTimes) => { Consume_Order(orderId, tarTag); }, tarTag);
                    }
                },
                errMsg =>
                {
                    TimerTask.RemoveTaskByTarget(timeTag);
                    var tarTag = "" + TimeUtils.GetCurrentTimeMs();
                    TimerTask.AddTask(3, (rTimes) => { Consume_Order(orderId, tarTag); }, tarTag);
                }
            );
        }

        public override void ReplenishmentPayOrder()
        {
            CheckOrderIds();
        }
        
        /// <summary>
        /// 添加接口AddPayOrder(string orderid)
        /// </summary>
        /// <param name="orderId"></param>
        private void AddPayOrder(string orderId)
        {
            var timeStamp = GetTimeStamp();
            _payedDic.Add(timeStamp, orderId);
            SaveDataToLocal();
            CheckExpiredData();
        }
        
        /// <summary>
        /// 判断payedDic中时间超过3天的数据，超过3天就删除
        /// </summary>
        private void CheckExpiredData()
        {
            var now = GetTimeStamp();
            var expiredList = new List<long>();
            foreach (var kvp in _payedDic)
            {
                if ((now - kvp.Key) > 259200) //259200秒=3天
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
            StarkSDK.API.PlayerPrefs.SetString(KeyName, data);
            StarkSDK.API.PlayerPrefs.Save();
        }

        /// <summary>
        /// 首次使用本地数据初始化payedDic
        /// </summary>
        private void LoadDataFromLocal()
        {
            if (StarkSDK.API.PlayerPrefs.HasKey(KeyName))
            {
                var data = StarkSDK.API.PlayerPrefs.GetString(KeyName);
                var lines = data.Split('\\');
                foreach (var line in lines)
                {
                    if (line == "") continue;
                    var arr = line.Split('|');
                    var key = long.Parse(arr[0]);
                    if (!_payedDic.ContainsKey(key))
                    {
                        _payedDic.Add(key, arr[1]);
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
            return _payedDic.ContainsValue(value);
        }
        
        /// <summary>
        /// 判断dic是否存在该value的接口，存在时删除该值并更新保存到本地
        /// </summary>
        /// <param name="value"></param>
        private void RemoveByOeder(string value)
        {
            if (_payedDic.ContainsValue(value))
            {
                var keyList = new List<long>();
                foreach (var kvp in _payedDic)
                {
                    if (kvp.Value == value)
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