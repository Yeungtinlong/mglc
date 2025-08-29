#if UNITY_EDITOR
namespace ByteDance.Union
{
    public class VEditorPayNoAccount : VAbsNoAccountPay
    {
        public override void PayNoAccount(string externalOrder)
        {
        }

        public override string GenerateNoAccountOrderInfo(VOrderInfoForNoAccountPay lgOrderInfoForPay)
        {
            return string.Empty;
        }
        

        public override void Dispose()
        {
        }
    }
}
#endif