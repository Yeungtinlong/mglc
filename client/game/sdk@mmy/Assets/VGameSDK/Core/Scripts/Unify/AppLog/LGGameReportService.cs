using System;

namespace ByteDance.Union
{
    public class LGGameReportService : Singeton<LGGameReportService>
    {
        private LGAbsGameReport _lgAbsGameReport;

        public LGGameReportService()
        {
#if UNITY_EDITOR
            this._lgAbsGameReport = new LGEditorGameReport();
#elif UNITY_ANDROID
            _lgAbsGameReport = new LGAndroidGameReport();
#elif UNITY_IOS
            _lgAbsGameReport = new LGEditorGameReport();
#endif
        }

        /// <summary>
        /// SDK预置游戏埋点 注册
        /// Ons the event register.
        /// </summary>
        /// <param name="method">method=[default,weixin,qq...] 注册方式.</param>
        /// <param name="isSuccess">isSuccess   状态string yes or no.</param>
        public void OnEventRegister(string method, bool isSuccess)
        {
            if (this._lgAbsGameReport != null)
            {
                this._lgAbsGameReport.OnEventRegister(method, isSuccess);
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        /// <summary>
        /// SDK预置游戏埋点 登录
        /// Ons the event login.
        /// </summary>
        /// <param name="method">method method=[default,weixin,qq...]  登录方式.</param>
        /// <param name="isSuccess">isSuccess   状态string yes or no.</param>
        public void OnEventLogin(string method, bool isSuccess)
        {
            if (this._lgAbsGameReport != null)
            {
                this._lgAbsGameReport.OnEventLogin(method, isSuccess);
            }
            else
            {
                throw new NotImplementedException();
            }
        }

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
        public void OnEventPurchase(string contentType, string contentName, string contentId,
            int contentNumber, string paymentChannel,
            string currency, bool isSuccess, int currencyAmount)
        {
            if (this._lgAbsGameReport != null)
            {
                this._lgAbsGameReport.OnEventPurchase(contentType, contentName, contentId, contentNumber,
                    paymentChannel, currency, isSuccess, currencyAmount);
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        /// <summary>
        /// SDK预置游戏埋点 绑定社交账号
        /// Ons the event access account.
        /// </summary>
        /// <param name="accountType">Account type 账号类型.</param>
        /// <param name="isSuccess">If set to <c>true</c> is success 状态string yes or no.</param>
        public void OnEventAccessAccount(string accountType, bool isSuccess)
        {
            if (this._lgAbsGameReport != null)
            {
                this._lgAbsGameReport.OnEventAccessAccount(accountType, isSuccess);
            }
            else
            {
                throw new NotImplementedException();
            }
        }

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
        public void OnEventQuest(string questId, string questType, string questName, int questNo,
            bool isSuccess, string description)
        {
            if (this._lgAbsGameReport != null)
            {
                this._lgAbsGameReport.OnEventQuest(questId, questType, questName, questNo, isSuccess, description);
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        /// <summary>
        /// SDK预置游戏埋点 升级
        /// Ons the event update level.
        /// </summary>
        /// <param name="level">Level 当前等级.</param>
        public void OnEventUpdateLevel(int level)
        {
            if (this._lgAbsGameReport != null)
            {
                this._lgAbsGameReport.OnEventUpdateLevel(level);
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        /// <summary>
        /// SDK预置游戏埋点 创建角色
        /// Ons the event create game role.
        /// </summary>
        /// <param name="gameRoleId">Game role identifier gameRoleId 当前等级.</param>
        public void OnEventCreateGameRole(string gameRoleId)
        {
            if (this._lgAbsGameReport != null)
            {
                this._lgAbsGameReport.OnEventCreateGameRole(gameRoleId);
            }
            else
            {
                throw new NotImplementedException();
            }
        }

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
        public void OnEventCheckOut(string contentType, string contentName, string contentId,
            int contentNumber,
            bool isVirtualCurrency, string virtualCurrency, string currency, bool isSuccess, int currencyAmount)
        {
            if (this._lgAbsGameReport != null)
            {
                this._lgAbsGameReport.OnEventCheckOut(contentType, contentName, contentId, contentNumber,
                    isVirtualCurrency, virtualCurrency, currency, isSuccess, currencyAmount);
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        /// <summary>
        /// SDK预置游戏埋点 添加至收藏. 
        /// Ons the event add to favorite.
        /// </summary>
        /// <param name="contentType">Content type 内容类型.</param>
        /// <param name="contentName">Content name 内容名.</param>
        /// <param name="contentId">Content identifier 内容ID.</param>
        /// <param name="contentNumber">Content number 内容数量.</param>
        /// <param name="isSuccess">If set to <c>true</c> is success 是否成功 yes or no.</param>
        public void OnEventAddToFavorite(string contentType, string contentName, string contentId,
            int contentNumber, bool isSuccess)
        {
            if (this._lgAbsGameReport != null)
            {
                this._lgAbsGameReport.OnEventAddToFavorite(contentType, contentName, contentId, contentNumber,
                    isSuccess);
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        /// <summary>
        /// SDK预置游戏埋点 添加支付渠道.
        /// Ons the event access payment channel.
        /// </summary>
        /// <param name="paymentChannel">Payment channel paymentChannel 支付渠道.</param>
        /// <param name="isSuccess">If set to <c>true</c> is success 是否成功 yes or no.</param>
        public void OnEventAccessPaymentChannel(string paymentChannel, bool isSuccess)
        {
            if (this._lgAbsGameReport != null)
            {
                this._lgAbsGameReport.OnEventAccessPaymentChannel(paymentChannel, isSuccess);
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        /// <summary>
        /// SDK预置游戏埋点 加入购买/购物车 .
        /// Ons the event add cart.
        /// </summary>
        /// <param name="contentType">Content type 内容类型.</param>
        /// <param name="contentName">Content name 内容名.</param>
        /// <param name="contentId">Content identifier 内容ID.</param>
        /// <param name="contentNumber">Content number 内容数量.</param>
        /// <param name="isSuccess">If set to <c>true</c> is success.</param>
        public void OnEventAddCart(string contentType, string contentName, string contentId, int contentNumber,
            bool isSuccess)
        {
            if (this._lgAbsGameReport != null)
            {
                this._lgAbsGameReport.OnEventAddCart(contentType, contentName, contentId, contentNumber, isSuccess);
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        /// <summary>
        /// SDK预置游戏埋点 查看内容/商品详情.
        /// Ons the content of the event view.
        /// </summary>
        /// <param name="contentType">Content type 内容类型.</param>
        /// <param name="contentName">Content name 内容名.</param>
        /// <param name="contentId">Content identifier 内容ID.</param>
        public void OnEventViewContent(string contentType, string contentName, string contentId)
        {
            if (this._lgAbsGameReport != null)
            {
                this._lgAbsGameReport.OnEventViewContent(contentType, contentName, contentId);
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        public void Dispose()
        {
            if (this._lgAbsGameReport != null)
            {
                this._lgAbsGameReport.Dispose();
            }
            else
            {
                throw new NotImplementedException();
            }
        }
    }
}