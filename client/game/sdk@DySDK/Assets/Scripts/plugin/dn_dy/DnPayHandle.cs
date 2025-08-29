using System;
using ShineEngine;
using StarkSDKSpace.UNBridgeLib.LitJson;
using UnityEngine;
using UnityEngine.Scripting;

[Preserve]
public class DnPayHandle : AIAPSDK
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
            _buyProduct(orderStr, callBack);
        }
    }

    private void _buyProduct(string orderStr, Action<PayResultData> callBack)
    {
        Debug.LogWarning("[订单->内购] 1.订单id：" + orderStr);
        var orderData = JsonMapper.ToObject<OrderData>(orderStr);
        Debug.LogWarning("[订单->内购] 1.是否米大师：" + orderData.isMidasPay());

        // payId 计费点id
        // price 金额（单位分）
        // payDesc 商品描述
        string[] ids = orderData.giftId.Split("_");
        int tmpPayId = int.Parse(ids[0]) * 1000 + int.Parse(ids[1]);
        var payParam = new Wb.PayParam(tmpPayId, orderData.amount, orderData.gameOrderId);
        payParam.SetGiftId(orderData.giftId);
        payParam.SetCustom(orderData.gameOrderId);
        payParam.SetLevelId(orderData.level.ToString());
        payParam.SetUserId(GameC.gameLogin._config.data.roleid.ToString()); 
        
        Debug.LogWarning("[订单->内购] payParam json = " + payParam.ToJson());
        var ver = Wb.MiniPayVer.Ver2;
        Wb.PayManager.Instance.MiniPay(ver, payParam, (result, payId, userData, orderId) =>
        {
            string resultMsg = "unknown";
            switch (result)
            {
                case Wb.PayStatus.PaySuccess:
                    Debug.LogWarning("[订单->内购] 支付成功");
                    Debug.LogWarning("[订单->内购] OrderPay 充值到账上报");
                    resultMsg = "支付成功";
                    Wb.TjManager.Instance.TjPayOnAccount(orderId);
                    break;
                case Wb.PayStatus.PayFail:
                    Debug.LogWarning("[订单->内购] 支付失败");
                    resultMsg = "支付失败";
                    break;
                case Wb.PayStatus.PayCancel:
                    Debug.LogWarning("[订单->内购] 支付取消");
                    resultMsg = "取消支付";
                    break;
                case Wb.PayStatus.PayNetError:
                    Debug.LogWarning("[订单->内购] 支付完成，遇到网络问题，请重新消耗订单");
                    resultMsg = "网络错误,请稍后再试";
                    break;
            }

            Debug.LogWarning("[订单->内购] payId = " + payId);
            Debug.LogWarning("[订单->内购] orderId = " + orderId);
            Debug.LogWarning("[订单->内购] userData = " + userData);
            
            callBack(new PayResultData()
            {
                code = result == Wb.PayStatus.PaySuccess ? 0 : -1,
                message = resultMsg
            });
        });
    }
}