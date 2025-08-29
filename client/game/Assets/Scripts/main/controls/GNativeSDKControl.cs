using System;
using ShineEngine;
using ShineEngine.LitJson;

public class GNativeSDKControl : NativeSDKControl
{
    private string _productID = null;


    /// <summary>
    /// 购买商品
    /// </summary>
    /// <param name="productID"></param>
    /// <param name="callBack"></param>
    public override void buyProduct(string productID, Action<PayResultData> callBack)
    {
        Ctrl.log("[IAP.Unity] 发起购买：" + productID);
        if (!string.IsNullOrEmpty(_productID))
        {
            Ctrl.log("[IAP.Unity] 正在交易中：" + _productID + " 无法进行新的交易：" + productID);
            if (GameC.main != null)
            {
                GameC.main.showTopTextInfo("正在交易中...");
            }
            return;
        }

        _productID = productID;
        if (GameC.main != null)
        {
            GameC.main.showSystemLoading(true);
        }

        // BIShineIapData.create("start", productID).sendAndDispose();
        base.buyProduct(productID, (resultData) =>
        {
            if (GameC.main != null)
            {
                GameC.main.showSystemLoading(false);
            }
            if (resultData.code != 0)
            {
                // BIShineIapData.create("fail", productID, resultData.message).sendAndDispose();
                Ctrl.log("[IAP.Unity] 购买失败：" + JsonMapper.ToJson(resultData));
                if (GameC.main != null)
                {
                    GameC.main.showTopTextInfo(resultData.message);
                }
                _productID = null;
            }
            else
            {
// #if !(SHINE_SDK_DNSDK || SHINE_SDK_WECHATMINI || DY_MINI_GAME)
//                 SystemLoadingLogic.show(new SystemLoadingData()
//                 {
//                     waitTime = 10000,
//                     over = () =>
//                     {
//                         Ctrl.log("[IAP.Unity] 等待结果超时，提示邮箱领取奖励");
//                         removeProductFinishCallBack(onProductFinishCallBack);
//                         _productID = null;
//                         BIShineIapData.create("timeOut", productID).sendAndDispose();
//                     }
//                 });
//                 Ctrl.log("[IAP.Unity] 付费成功，等待验证结果，验证失败没有回复");
//                 addProductFinishCallBack(onProductFinishCallBack);
//
// #else
                Ctrl.log("[IAP.Unity] 交易结束：" + JsonMapper.ToJson(resultData));
                _productID = null;
// #endif
            }

            callBack(resultData);
        });
    }

    // /// <summary>
    // /// 商品购买成功回调
    // /// </summary>
    // /// <param name="token"></param>
    // /// <param name="resultData"></param>
    // private void onProductFinishCallBack(TransactionSucessData data)
    // {
    //     Ctrl.log("[IAP.Unity] 商品成功确认消费 : " + JsonMapper.ToJson(data));
    //     if (data.code == ResultData.OK && _productID == data.productId)
    //     {
    //         SystemLoadingLogic.dispose();
    //         removeProductFinishCallBack(onProductFinishCallBack);
    //         _productID = null;
    //         //修改邮件中对应商品邮件的状态
    //         EventGetEmailRewardData.create(data.transactionToken).dispatch();
    //     }
    // }
}