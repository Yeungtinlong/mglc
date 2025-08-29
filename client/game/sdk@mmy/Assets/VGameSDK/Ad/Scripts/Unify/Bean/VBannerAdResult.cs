using System;
using UnityEngine;

namespace ByteDance.Union
{
    public class VBannerAdResult
    {
        private AndroidJavaObject _bannerAdResult;

        public VBannerAdResult(AndroidJavaObject bannerAdResult)
        {
            _bannerAdResult = bannerAdResult;
        }

        public string RequestId { get; set; }

        public int Loaction { get; set; }

        public void Close()
        {
            if (_bannerAdResult != null)
            {
                var runnable = new AndroidJavaRunnable(() =>
                {
                    try
                    {
                        _bannerAdResult.Call("close");
                    }
                    catch (Exception e)
                    {
                        Log.E("Close Banner Ad exception " + e);
                    }
                });
                LGAndroidCoreObjectFactory.GetActivity().Call("runOnUiThread", runnable);
            }
        }
    }
}