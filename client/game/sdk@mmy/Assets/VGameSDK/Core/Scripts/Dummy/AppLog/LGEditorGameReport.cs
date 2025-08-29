namespace ByteDance.Union
{
    public class LGEditorGameReport : LGAbsGameReport
    {
        public override void OnEventRegister(string method, bool isSuccess)
        {
        }

        public override void OnEventLogin(string method, bool isSuccess)
        {
        }

        public override void OnEventPurchase(string contentType, string contentName, string contentId,
            int contentNumber, string paymentChannel,
            string currency, bool isSuccess, int currencyAmount)
        {
        }

        public override void OnEventAccessAccount(string accountType, bool isSuccess)
        {
        }

        public override void OnEventQuest(string questId, string questType, string questName, int questNo,
            bool isSuccess, string description)
        {
        }

        public override void OnEventUpdateLevel(int level)
        {
        }

        public override void OnEventCreateGameRole(string gameRoleId)
        {
        }

        public override void OnEventCheckOut(string contentType, string contentName, string contentId,
            int contentNumber,
            bool isVirtualCurrency, string virtualCurrency, string currency, bool isSuccess, int currencyAmount)
        {
        }

        public override void OnEventAddToFavorite(string contentType, string contentName, string contentId,
            int contentNumber, bool isSuccess)
        {
        }

        public override void OnEventAccessPaymentChannel(string paymentChannel, bool isSuccess)
        {
        }

        public override void OnEventAddCart(string contentType, string contentName, string contentId, int contentNumber,
            bool isSuccess)
        {
        }

        public override void OnEventViewContent(string contentType, string contentName, string contentId)
        {
        }

        public override void Dispose()
        {
        }
    }
}