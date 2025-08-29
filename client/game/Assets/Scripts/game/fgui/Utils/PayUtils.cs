using ShineEngine;
#if !UNITY_EDITOR && (SHINE_SDK_WECHATMINI || SHINE_SDK_DNSDK)
using WeChatWASM;
#endif

public static class PayUtils
{
    /// <summary>
    /// 获取客户端平台
    /// wx.getSystemInfo 是异步的调用格式，但是是同步返回
    /// </summary>
    public static string getPlatform()
    {
        var platform = "";
#if !UNITY_EDITOR
    #if (SHINE_SDK_WECHATMINI || SHINE_SDK_DNSDK)
            WX.GetSystemInfo(new GetSystemInfoOption
            {
                success = systemInfo =>
                {
                    platform = systemInfo.platform;
                }
            });
    #else
        #if DY_MINI_GAME
            platform = Wb.CoreManager.Instance.GetSystemInfo().platform;
        #else
            var channel = LocalSetting.channel;
            platform = channel switch
            {
                "dnAndroid" => "android",
                "dnIos" => "ios",
                _ => platform
            };
        #endif
    #endif 
#endif
        return platform;
    }

    /// <summary>
    /// 获取支付类型
    /// </summary>
    /// <returns></returns>
    public static int getPayType()
    {
        var payType = EnumPayType.wx;
#if !UNITY_EDITOR
    #if (SHINE_SDK_WECHATMINI || SHINE_SDK_DNSDK)
            var platform = getPlatform();
            if (!string.IsNullOrEmpty(platform))
            {
                if ("mac".Equals(platform))
                {
                    payType = EnumPayType.qrCode;
                }
                else if (!"ios".Equals(platform))
                {
                    payType = EnumPayType.midas;
                }
            }
    #else
        #if DY_MINI_GAME
            payType = EnumPayType.dn;
        #else
            var channel = LocalSetting.channel;
            payType = channel switch
            {
                "dnAndroid" => EnumPayType.dnAndroid,
                "dnIos" => EnumPayType.dnIos,
                _ => payType
            };
        #endif
    #endif   
#endif
        return payType;
    }

    /// <summary>
    /// 获取订单来源
    /// </summary>
    /// <returns></returns>
    public static int getSource()
    {
        var platform = getPlatform();
        var source = platform switch
        {
            "android" => EnumPlatformType.android,
            "ios" => EnumPlatformType.ios,
            _ => EnumPlatformType.other
        };
        return source;
    }


    /// <summary>
    /// 发起支付
    /// </summary>
    /// <param name="goodsId"></param>
    /// <param name="goodsType"></param>
    /// <param name="goodsAttach"></param>
    public static void doPay(int goodsId, int goodsType, string goodsAttach = "")
    {
        // var price = ShopSystemUtils.getGoodsPrice(goodsId, goodsType);
        // var isEnough = ResSystemUtils.isEnoughResData(GResType.Voucher, price * GConstant.voucherRate);
        //
        // if (goodsType != EnumGoodsType.voucher && isEnough)
        // {
        //     if (ShopSystemUtils.isNoReminderVoucher())
        //     {
        //         voucherPay(goodsId, goodsType, goodsAttach);
        //     }
        //     else
        //     {
        //         // TODO: 弹出提示
        //         // BoardVoucherPurchaseLogic.show(new BoardVoucherPurchaseData()
        //         // {
        //         //     price = price  * GConstant.voucherRate,
        //         //     goodsId = goodsId,
        //         //     goodsType = goodsType,
        //         //     goodsAttach = goodsAttach
        //         // });
        //     }
        // }
        // else
        // {
        //     rmbPay(goodsId, goodsType, goodsAttach);
        // }
    }


    /// <summary>
    /// 代金券支付
    /// </summary>
    /// <param name="goodsId"></param>
    /// <param name="goodsType"></param>
    /// <param name="goodsAttach"></param>
    public static void voucherPay(int goodsId, int goodsType, string goodsAttach = "")
    {
        // var evt = EventShopData.create();
        // evt.type = evt.voucherPurchaseType();
        // evt.goodsId = goodsId;
        // evt.goodsType = goodsType;
        // evt.goodsAttach = goodsAttach;
        // evt.dispatch();
    }
    
    /// <summary>
    /// 人民币支付
    /// </summary>
    /// <param name="goodsId"></param>
    /// <param name="goodsType"></param>
    /// <param name="goodsAttach"></param>
    public static void rmbPay(int goodsId, int goodsType, string goodsAttach = "")
    {
//         var source = getSource();
//         var payType = getPayType();
// #if !UNITY_EDITOR && (SHINE_SDK_WECHATMINI || SHINE_SDK_DNSDK)
//         if (payType == EnumPayType.wx)
//         {
//             var option = new ShowModalOption();
//             option.content = "即将进入客服会话。在客服会话中点击右下角图片即可开始充值";
//             option.confirmText = "去充值";
//             
//             option.success = result =>
//             {
//                 if (result.confirm)
//                 {
//                     EventCreateOrderData.create(goodsId, goodsType, source, payType, goodsAttach).dispatch();
//                 }
//             };
//             WX.ShowModal(option);
//             return;
//         }
// #endif
//         EventCreateOrderData.create(goodsId, goodsType, source, payType, goodsAttach).dispatch();
    }

    /// <summary>
    /// 是否隐藏付费入口
    /// </summary>
    /// <returns></returns>
    public static bool hidePaymentProduct()
    {
        return MainC.remoteConfig.isAuditing() && "ios".Equals(getPlatform());
    }
}