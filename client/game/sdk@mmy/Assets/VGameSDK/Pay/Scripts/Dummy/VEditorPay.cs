#if UNITY_EDITOR
namespace ByteDance.Union
{
    public class VEditorPay : VAbsPay
    {
        public override void Pay(string externalOrder)
        {
        }

        public override string GenerateOrderInfo(VOrderInfoForPay lgOrderInfoForPay)
        {
            return string.Empty;
        }

        public override void QueryPaySupport(long totalAmount)
        {
        }

        public override void Dispose()
        {
        }
    }
}
#endif