
using System;
using System.Runtime.InteropServices;
using UnityEngine;

namespace Wb
{
#if UNITY_IOS
    internal class ADIos : ADBase
    {

        public override void init()
        {
        }

        public override void OpenAd(string adName)
        {
            IosBridge.OpenAd(adName);
        }
		[System.Obsolete("此方法已过时")]
        public override void OpenAd(string adName, int width, int height, int x, int y)
        {
            IosBridge.OpenYsAd(adName, width, height, x, y);
        }
		public override void OpenYsAd(string adName, int width, int height, int x, int y)
        {
			IosBridge.OpenYsAd(adName, width, height, x, y);
        }
        public override void CloseAd(string adName)
        {
            IosBridge.CloseAd(adName);
        }
        public override bool IsAdReady(string adName)
        {
            return IosBridge.IsAdReady(adName);
        }

        public override bool IsAdBeOpenInLevel(string adName, int level)
        {
            return IosBridge.IsAdBeOpenInLevel(adName, level);
        }

        public override string GetAdPositionParam(string adName, string param)
        {
            return IosBridge.GetAdPositionParam(adName, param);
        }

        public override bool IsAdTypeExist(string adName)
        {
            return IosBridge.IsAdTypeExist(adName);
        }

        public override int GetVideoLimitOpenNum()
        {
            return IosBridge.GetVideoLimitOpenNum();
        }

        public override void OpenAutoPos(string adName)
        {
            IosBridge.OpenAutoPos(adName);
        }

        public override void CloseAutoPos(string adName)
        {
            IosBridge.CloseAutoPos(adName);
        }
    }
#endif
}
