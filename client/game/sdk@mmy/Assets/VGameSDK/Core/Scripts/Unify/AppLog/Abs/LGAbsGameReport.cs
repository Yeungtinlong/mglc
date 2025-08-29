using System;

namespace ByteDance.Union
{
    /// <summary>
    /// SDK预置游戏埋点.
    /// </summary>
    public abstract class LGAbsGameReport : IDisposable
    {
        /// <summary>
        /// SDK预置游戏埋点 注册
        /// Ons the event register.
        /// </summary>
        /// <param name="method">method=[default,weixin,qq...] 注册方式.</param>
        /// <param name="isSuccess">isSuccess   状态string yes or no.</param>
        public abstract void OnEventRegister(string method, bool isSuccess);

        /// <summary>
        /// SDK预置游戏埋点 登录
        /// Ons the event login.
        /// </summary>
        /// <param name="method">method method=[default,weixin,qq...]  登录方式.</param>
        /// <param name="isSuccess">isSuccess   状态string yes or no.</param>
        public abstract void OnEventLogin(string method,
            bool isSuccess);

        /// <summary>
        /// SDK预置游戏埋点 支付
        /// Ons the event purchase.
        /// </summary>
        /// <param name="contentType">Content type 内容类型.</param>
        /// <param name="contentName">Content name 内容名称.</param>
        /// <param name="contentId">Content identifier 内容id.</param>
        /// <param name="contentNumber">Content number 内容数量.</param>
        /// <param name="paymentChannel">Payment channel 支付渠道.</param>
        /// <param name="currency">Currency 币种.</param>
        /// <param name="isSuccess">If set to <c>true</c> is success 状态string yes or no.</param>
        /// <param name="currencyAmount">Currency amount 金额，不能为0.</param>
        public abstract void OnEventPurchase(string contentType,
            string contentName,
            string contentId,
            int contentNumber,
            string paymentChannel,
            string currency,
            bool isSuccess,
            int currencyAmount);

        /// <summary>
        /// SDK预置游戏埋点 绑定社交账号
        /// Ons the event access account.
        /// </summary>
        /// <param name="accountType">Account type 账号类型.</param>
        /// <param name="isSuccess">If set to <c>true</c> is success 状态string yes or no.</param>
        public abstract void OnEventAccessAccount(string accountType,
            bool isSuccess);

        /// <summary>
        /// SDK预置游戏埋点 进行任务
        /// Ons the event quest.
        /// </summary>
        /// <param name="questId">Quest identifier 任务id.</param>
        /// <param name="questType">Quest type 任务类型.</param>
        /// <param name="questName">Quest name 教学/任务/副本名.</param>
        /// <param name="questNo">Quest no 第几个任务.</param>
        /// <param name="isSuccess">If set to <c>true</c> is success 状态string yes or no.</param>
        /// <param name="description">Description.</param>
        public abstract void OnEventQuest(string questId,
            string questType,
            string questName,
            int questNo,
            bool isSuccess,
            string description);

        /// <summary>
        /// SDK预置游戏埋点 升级
        /// Ons the event update level.
        /// </summary>
        /// <param name="level">Level 当前等级.</param>
        public abstract void OnEventUpdateLevel(int level);

        /// <summary>
        /// SDK预置游戏埋点 创建角色
        /// Ons the event create game role.
        /// </summary>
        /// <param name="gameRoleId">Game role identifier gameRoleId 当前等级.</param>
        public abstract void OnEventCreateGameRole(string gameRoleId);

        /// <summary>
        /// Ons the event check out.
        /// SDK预置游戏埋点 提交购买/下单
        /// </summary>
        /// <param name="contentType">Content type 内容类型.</param>
        /// <param name="contentName">Content name 商品/内容名.</param>
        /// <param name="contentId">Content identifier 商品ID/内容ID.</param>
        /// <param name="contentNumber">Content number 商品数量.</param>
        /// <param name="isVirtualCurrency">If set to <c>true</c> is virtual currency 是否使用的是虚拟货币.</param>
        /// <param name="virtualCurrency">Virtual currency 虚拟币币种.</param>
        /// <param name="currency">Currency 真实货币类型.</param>
        /// <param name="isSuccess">If set to <c>true</c> is success 是否成功 yes or no.</param>
        /// <param name="currencyAmount">Currency amount 货币金额.</param>
        public abstract void OnEventCheckOut(string contentType,
            string contentName,
            string contentId,
            int contentNumber,
            bool isVirtualCurrency,
            string virtualCurrency,
            string currency,
            bool isSuccess,
            int currencyAmount);

        /// <summary>
        /// SDK预置游戏埋点 添加至收藏. 
        /// Ons the event add to favorite.
        /// </summary>
        /// <param name="contentType">Content type 内容类型.</param>
        /// <param name="contentName">Content name 内容名.</param>
        /// <param name="contentId">Content identifier 内容ID.</param>
        /// <param name="contentNumber">Content number 内容数量.</param>
        /// <param name="isSuccess">If set to <c>true</c> is success 是否成功 yes or no.</param>
        public abstract void OnEventAddToFavorite(string contentType,
            string contentName,
            string contentId,
            int contentNumber,
            bool isSuccess);

        /// <summary>
        /// SDK预置游戏埋点 添加支付渠道.
        /// Ons the event access payment channel.
        /// </summary>
        /// <param name="paymentChannel">Payment channel paymentChannel 支付渠道.</param>
        /// <param name="isSuccess">If set to <c>true</c> is success 是否成功 yes or no.</param>
        public abstract void OnEventAccessPaymentChannel(string paymentChannel,
            bool isSuccess);

        /// <summary>
        /// SDK预置游戏埋点 加入购买/购物车 .
        /// Ons the event add cart.
        /// </summary>
        /// <param name="contentType">Content type 内容类型.</param>
        /// <param name="contentName">Content name 内容名.</param>
        /// <param name="contentId">Content identifier 内容ID.</param>
        /// <param name="contentNumber">Content number 内容数量.</param>
        /// <param name="isSuccess">If set to <c>true</c> is success.</param>
        public abstract void OnEventAddCart(string contentType,
            string contentName,
            string contentId,
            int contentNumber,
            bool isSuccess);

        /// <summary>
        /// SDK预置游戏埋点 查看内容/商品详情.
        /// Ons the content of the event view.
        /// </summary>
        /// <param name="contentType">Content type 内容类型.</param>
        /// <param name="contentName">Content name 内容名.</param>
        /// <param name="contentId">Content identifier 内容ID.</param>
        public abstract void OnEventViewContent(string contentType,
            string contentName,
            string contentId);

        /// <summary>
        /// 将Dispose变为必须要被实现的方法，各个平台都要实现此方法去释放资源，避免内存泄漏.
        /// </summary>
        public abstract void Dispose();
    }
}