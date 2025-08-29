
using System;
using UnityEngine;

namespace Wb
{
    internal class ADAndroid : ADBase
    {
        private AndroidJavaObject curActivity;

        public override void init()
        {
        }


        public override void OpenAd(string adName)
        {
            AndroidBridge.Instance.CallFun("openAd", adName);
        }
        [System.Obsolete("此方法已过时")]
        public override void OpenAd(string adName, int width, int height, int x, int y)
        {
            AndroidBridge.Instance.CallFun("openYsAd", adName, width, height, x, y);
        }
        public override void OpenYsAd(string adName, int width, int height, int x, int y)
        {
            AndroidBridge.Instance.CallFun("openYsAd", adName, width, height, x, y, 1); // openYsAdLimitSize
        }
        public override void CloseAd(string adName)
        {
            AndroidBridge.Instance.CallFun("closeAd", adName);
        }
        public override bool IsAdReady(string adName)
        {
            return AndroidBridge.Instance.CallFun<bool>("isAdReady", adName);
        }

        public override bool IsAdBeOpenInLevel(string adName, int level)
        {
            return AndroidBridge.Instance.CallFun<bool>("isAdBeOpenInLevel", adName, level);
        }

        public override string GetAdPositionParam(string adName, string param)
        {
            return AndroidBridge.Instance.CallFun<string>("getAdPositionParam", adName, param);
        }

        public override bool IsAdTypeExist(string adName)
        {
            return AndroidBridge.Instance.CallFun<bool>("isAdTypeExist", adName);
        }

        public override int GetVideoLimitOpenNum()
        {
            return AndroidBridge.Instance.CallFun<int>("getVideoLimitOpenNum");
        }

        public override string GetNativeData(string posName)
        {
            return AndroidBridge.Instance.CallFun<string>("getNativeData", posName);
        }

        public override void ShowMsgAD(string posName, string rectInfo)
        {
            AndroidBridge.Instance.CallFun("showMsgAD", posName, rectInfo);
        }

        public override void CloseMSGAD(string posName)
        {
            AndroidBridge.Instance.CallFun("closeMSGAD", posName);
        }

        public override void SetHideAdFlag(bool isHide)
        {
            int status = isHide ? 1 : 0;
            AndroidBridge.Instance.CallFun("setHideAdFlag", status);
        }

        public override bool GetHideAdFlag()
        {
            int status = AndroidBridge.Instance.CallFun<int>("getHideAdFlag");
            return (status != 1 ? false : true);
        }


        public override void OpenAutoPos(string pos)
        {
            AndroidBridge.Instance.CallFun("openAutoPos", pos);
        }

        public override void CloseAutoPos(string pos)
        {
            AndroidBridge.Instance.CallFun("closeAutoPos", pos);
        }

        public override int GetBannerHeight(string pos)
        {
            return AndroidBridge.Instance.CallFun<int>("getBannerHeight", pos);
        }
    }
}
