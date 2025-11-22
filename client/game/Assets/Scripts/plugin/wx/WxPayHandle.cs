using System;
using LitJson;
using ShineEngine;
using UnityEngine.Scripting;
using WeChatWASM;

[Preserve]
public class WxPayHandle : AIAPSDK
{
    public override void initSDK()
    {
    }

    public override void buyProduct(string orderStr, Action<PayResultData> callBack)
    {
        var orderData = JsonMapper.ToObject<OrderData>(orderStr);
        if (orderData.isQrCodePay())
        {
            // todo 显示二维码
        }
        else
        {
            _buyProduct(orderStr,callBack);
        }
    }

    private void _buyProduct(string orderStr, Action<PayResultData> callBack)
    {
        Ctrl.log("[订单->内购] 1.订单id：" + orderStr);
        var orderData = JsonMapper.ToObject<OrderData>(orderStr);
        Ctrl.log("[订单->内购] 1.是否米大师：" + orderData.isMidasPay());
        if (orderData.isMidasPay())
        {
            var data = new RequestMidasPaymentOption
            {
                mode = "game",
                env = 0,
                offerId = orderData.offerId,
                currencyType = "CNY",
                platform = "android",
                zoneId = "1",
                buyQuantity = orderData.amount,
                outTradeNo = orderData.outTradeNo,
                success = result => {
                    Ctrl.errorLog("[订单->内购] 2.米大师支付成功..." + result);
                },
                fail = error =>
                {
                    Ctrl.errorLog("WxPayHandle midasPay failed code" + error.errCode + ", msg=" + error.errMsg);
                    Ctrl.errorLog("[订单->内购] 2.米大师支付失败... code:" + error.errCode + ", msg:" + error.errMsg);
                },
                complete = result =>
                { 
                    Ctrl.errorLog("[订单->内购] 2.米大师支付完成... code:" + "code:"+ result.errCode + " " + result.errMsg);
                    

                    var payStatus = EnumDnPayStatus.fail;
                    switch (result.errCode)
                    {
                        case 0:
                            payStatus = EnumDnPayStatus.success;
                            break;
                        case -2:
                        case 1:
                        case 7:
                            payStatus = EnumDnPayStatus.cancel;
                            break;
                    }
                    Ctrl.errorLog("动能支付统计-米大师 orderId=" + orderData.gameOrderId + ", status=" +payStatus);
                    callBack(new PayResultData()
                    {
                        payState = payStatus,
                        code = (int)result.errCode,
                        message = "code:"+ result.errCode + " " + result.errMsg
                    });
                },
            };
            Ctrl.log("[订单->内购] 1.发起米大师支付...");
            WX.RequestMidasPayment(data);
        }
        else
        {
            var paramData = new OpenCustomerServiceConversationOption
            {
                sessionFrom = orderStr,
                showMessageCard = true,
                sendMessageTitle = "我要充值" + (orderData.amount / 100).ToString("0.00") + "元",
                sendMessageImg = "https://cdn.fairgame.cn/boxhero2/pay_2.png",
                complete = (result =>
                {
                    
                    Ctrl.errorLog("[订单->内购] 2.发起客服会话结束：" +  result.errMsg);
                    // 动能支付统计
                    if (result.errMsg.Contains("fail"))
                    {
                        Ctrl.errorLog("[订单->内购] 3.用户取消发起客服会话：");
                        callBack(new PayResultData()
                        {
                            payState = EnumDnPayStatus.cancel,
                            code = 0,
                            message = result.errMsg
                        });
                    }
                    else{
                        callBack(new PayResultData()
                        {
                            code = 0,
                            message = result.errMsg
                        });
                    }
                    
                })
            };
            Ctrl.errorLog("[订单->内购] 2.发起客服回话...");
            WX.OpenCustomerServiceConversation(paramData);
        }
    }
}