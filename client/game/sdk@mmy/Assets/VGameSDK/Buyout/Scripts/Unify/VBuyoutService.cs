namespace ByteDance.Union
{
    public class VBuyoutService : Singeton<VBuyoutService>
    {
        private VAbsBuyout _absBuyout;


        public VBuyoutService()
        {
#if UNITY_EDITOR
            this._absBuyout = new VEditorBuyout();
#elif UNITY_ANDROID
            this._absBuyout = new VAndroidBuyout();
#elif UNITY_IOS
            
#endif
        }

        public void SwitchBuyoutIntercept()
        {
            if (_absBuyout != null)
            {
                _absBuyout.SwitchBuyoutIntercept();
            }
        }

        public void TriggerBuyoutRemind()
        {
            if (_absBuyout != null)
            {
                _absBuyout.TriggerBuyoutRemind();
            }
        }
        
        public void Dispose()
        {
            if (_absBuyout != null)
            {    
                _absBuyout.Dispose();
            }
        }

    }
}