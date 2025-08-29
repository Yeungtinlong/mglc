using UnityEngine;

#if UNITY_ANDROID

namespace ByteDance.Union
{
    public class LGAndroidGameReport : LGAbsGameReport
    {
        
        private static AndroidJavaObject instance = new AndroidJavaObject("com.bytedance.applog.GameReportHelper");
        
        /**
         * SDK预置游戏埋点 注册
         * @param method method=[default,weixin,qq...] 注册方式
         * @param isSuccess	状态string yes or no
         */
        public override void OnEventRegister(string method, bool isSuccess)
        {
            instance.CallStatic("onEventRegister", method, isSuccess);
        }

        /**
         * SDK预置游戏埋点 登录
         * @param method method=[default,weixin,qq...]  登录方式
         * @param isSuccess	状态string yes or no
         */
        public override void OnEventLogin(string method, bool isSuccess)
        {
            instance.CallStatic("onEventLogin", method, isSuccess);
        }

        /**
         * SDK预置游戏埋点 支付
         * @param contentType 内容类型
         * @param contentName 内容名称
         * @param contentId 内容id
         * @param contentNumber 内容数量
         * @param paymentChannel 支付渠道
         * @param currency 币种
         * @param isSuccess 状态string yes or no
         * @param currencyAmount 金额，不能为0
         */
        public override void OnEventPurchase(string contentType, string contentName, string contentId, int contentNumber, string paymentChannel,
            string currency, bool isSuccess, int currencyAmount)
        {
            instance.CallStatic(
                "onEventPurchase",
                contentType,
                contentName,
                contentId,
                contentNumber,
                paymentChannel,
                currency,
                isSuccess,
                currencyAmount);
        }

        /**
         * SDK预置游戏埋点 绑定社交账号
         * @param accountType 账号类型
         * @param isSuccess 状态string yes or no
         */
        public override void OnEventAccessAccount(string accountType, bool isSuccess)
        {
            instance.CallStatic("onEventAccessAccount", accountType, isSuccess);
        }

        /**
         * SDK预置游戏埋点 进行任务
         * @param questId 任务id
         * @param questType 任务类型
         * @param questName 教学/任务/副本名
         * @param questNo 第几个任务
         * @param isSuccess 状态string yes or no
         * @param description 其他描述
         */
        public override void OnEventQuest(string questId, string questType, string questName, int questNo, bool isSuccess, string description)
        {
            instance.CallStatic(
                "onEventQuest",
                questId,
                questType,
                questName,
                questNo,
                isSuccess,
                description);
        }

        /**
         * SDK预置游戏埋点 升级
         * @param level 当前等级
         */
        public override void OnEventUpdateLevel(int level)
        {
            instance.CallStatic("onEventUpdateLevel", level);
        }

        /**
         * SDK预置游戏埋点 创建角色
         * @param gameRoleId 当前等级
         */
        public override void OnEventCreateGameRole(string gameRoleId)
        {
            instance.CallStatic("onEventCreateGameRole", gameRoleId);
        }

        /**
         * SDK预置游戏埋点 提交购买/下单
         * @param contentType 内容类型
         * @param contentName 商品/内容名
         * @param contentId 商品ID/内容ID
         * @param contentNumber 商品数量
         * @param isVirtualCurrency 是否使用的是虚拟货币
         * @param virtualCurrency 虚拟币币种
         * @param currency 真实货币类型
         * @param isSuccess 是否成功 yes or no
         * @param currencyAmount 货币金额
         */
        public override void OnEventCheckOut(string contentType, string contentName, string contentId, int contentNumber,
            bool isVirtualCurrency, string virtualCurrency, string currency, bool isSuccess, int currencyAmount)
        {
            instance.CallStatic(
                "onEventCheckOut",
                contentType,
                contentName,
                contentId,
                contentNumber,
                isVirtualCurrency,
                virtualCurrency,
                currency,
                isSuccess,
                currencyAmount);
        }

        /**
         * SDK预置游戏埋点 添加至收藏
         * @param contentType 内容类型
         * @param contentName 内容名
         * @param contentId 内容ID
         * @param contentNumber 内容数量
         * @param isSuccess 是否成功 yes or no
         */
        public override void OnEventAddToFavorite(string contentType, string contentName, string contentId, int contentNumber, bool isSuccess)
        {
            instance.CallStatic(
                "onEventAddToFavorite",
                contentType,
                contentName,
                contentId,
                contentNumber,
                isSuccess);
        }
        
        /**
         * SDK预置游戏埋点 添加支付渠道
         * @param paymentChannel 支付渠道
         * @param isSuccess 是否成功 yes or no
         */
        public override void OnEventAccessPaymentChannel(string paymentChannel, bool isSuccess)
        {
            instance.CallStatic("onEventAccessPaymentChannel", paymentChannel, isSuccess);
        }

        /**
         * SDK预置游戏埋点 加入购买/购物车
         * @param contentType 内容类型
         * @param contentName 内容名
         * @param contentId 内容ID
         * @param contentNumber 内容数量
         * @param isSuccess 是否成功 yes or no
         */
        public override void OnEventAddCart(string contentType, string contentName, string contentId, int contentNumber, bool isSuccess)
        {
            instance.CallStatic(
                "onEventAddCart",
                contentType,
                contentName,
                contentId,
                contentNumber,
                isSuccess);
        }

        /**
         * SDK预置游戏埋点 查看内容/商品详情
         * @param contentType 内容类型
         * @param contentName 内容名
         * @param contentId 内容ID
         */
        public override void OnEventViewContent(string contentType, string contentName, string contentId)
        {
            instance.CallStatic(
                "onEventViewContent",
                contentType,
                contentName,
                contentId);
        }

        public override void Dispose()
        {
            
        }
    }
}
#endif