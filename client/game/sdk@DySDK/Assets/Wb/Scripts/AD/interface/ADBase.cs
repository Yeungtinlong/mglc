
namespace Wb
{
     abstract public class ADBase
    {
        public virtual void init() { }
        //设置是否显示Pc模拟广告
        public virtual void SetIsShowPcAd(bool isShow) { }
        public virtual void OpenAd(string adName) { }
        [System.Obsolete("此方法已过时")]
        public virtual void OpenAd(string adName, int width, int height, int x, int y) { }
        public virtual void OpenAd(string adName, bool multiton, string[] multitonRewardMsg, int multitonRewardTime, bool progressTip) { }
        public virtual void OpenYsAd(string adName, int width, int height, int x, int y) { }
        public virtual void CloseAd(string adName) { }
        public virtual bool IsAdReady(string adName)
        {
            return true;
        }
        public virtual void InitAd() { }
        
        public virtual bool IsAdBeOpenInLevel(string adName, int level)
        {
            return true;
        }

        public virtual string GetAdPositionParam(string adName, string param)
        {
            return "";
        }

        public virtual bool IsAdTypeExist(string adType)
        {
            return true;
        }

        public virtual int GetVideoLimitOpenNum()
        {
            return 0;
        }

        public virtual string GetNativeData(string posName)
        {
            return "";
        }

        public virtual void ShowMsgAD(string posName, string rectInfo)
        {
        }

        public virtual void CloseMSGAD(string posName)
        {

        }

        public virtual void SetHideAdFlag(bool isHide)
        {

        }

        public virtual bool GetHideAdFlag()
        {
            return false;
        }

        public virtual void OpenAutoPos(string pos)
        {

        }

        public virtual void CloseAutoPos(string pos)
        {
            
        }

        public virtual int GetBannerHeight(string pos)
        {
            return 0;
        }
    }

}