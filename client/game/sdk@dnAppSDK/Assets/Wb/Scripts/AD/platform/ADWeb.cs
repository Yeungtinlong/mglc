using UnityEngine;

namespace Wb
{
    public class ADWeb : ADBase
    {
#if UNITY_WEBGL
        public override void OpenAd(string adName)
        {
            Debug.Log("OpenAd adName = " + adName);
            MiniGameBridge.OpenAd(adName);
        }

        public override bool IsAdReady(string adName)
        {
            return MiniGameBridge.IsAdReady(adName);
        }

        public override void CloseAd(string adName)
        {
            MiniGameBridge.CloseAd(adName);
        }
        
        public override bool IsAdBeOpenInLevel(string adName, int level)
        {
            return MiniGameBridge.IsAdBeOpenInLevel(adName, level);
        }
#endif
    }
}
