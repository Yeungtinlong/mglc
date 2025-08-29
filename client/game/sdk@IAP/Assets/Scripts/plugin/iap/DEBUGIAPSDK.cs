using System;
using ShineEngine;

#if UNITY_EDITOR

public class DEBUGIAPSDK : AIAPSDK
{
    public override void initSDK()
    {
    }

    public override void buyProduct(string productID, Action<ResultData> callBack)
    {
        callBack(new ResultData());

        //测试 2秒 以后完成购买
        TimeDriver.instance.setTimeOut((() =>
        {
            onBuyProductFinish(new TransactionSucessData()
            {
                productId = productID,
                transactionId = "Test:" + Guid.NewGuid(),
                transactionToken = Guid.NewGuid().ToString()
            });
        }), 2000);
    }
}

#endif