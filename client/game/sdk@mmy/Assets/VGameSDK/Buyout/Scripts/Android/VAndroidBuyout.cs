using System;
using UnityEngine;

namespace ByteDance.Union
{
    public class VAndroidBuyout : VAbsBuyout
    {
        
        private AndroidJavaClass BuyoutClass = new AndroidJavaClass("com.ss.union.game.sdk.v.buyout.VGameBuyout");
        
        private AndroidJavaClass RemindActivityClass = new AndroidJavaClass("com.playgame.buyoutsdk.ui.RemindActivity");
        
        public override void SwitchBuyoutIntercept()
        {
            var runnable = new AndroidJavaRunnable(() =>
            {
                try
                {
                    BuyoutClass.CallStatic("switchBuyoutIntercept");
                }
                catch
                {
                }
            });
            LGAndroidCoreObjectFactory.GetActivity().Call("runOnUiThread", runnable);
        }

        public override void TriggerBuyoutRemind()
        {
            var runnable = new AndroidJavaRunnable(() =>
            {
                try
                {
                    RemindActivityClass.CallStatic("remindOpenAppInVApp", LGAndroidCoreObjectFactory.GetActivity());
                }
                catch(Exception e)
                {
                    Debug.LogError(e);
                }
            });
            LGAndroidCoreObjectFactory.GetActivity().Call("runOnUiThread", runnable);
        }

        public override void Dispose()
        {
            
        }
    }
}