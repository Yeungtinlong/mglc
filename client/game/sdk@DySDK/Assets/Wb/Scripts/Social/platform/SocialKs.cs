#if KS_MINI_GAME
using Wb.Extend;
using com.kwai.mini.game;
using com.kwai.mini.game.share;
namespace Wb
{
    class SocialKs : SocialBase
    {
        private const string Tag = "Social";

        public override void init()
        {

        }

        private void OnShareSuccess()
        {
            Log.Debug(Tag, "分享成功 OnShareSuccess ");
            Wb.SocialManager.Instance.ShareAppMessageCallBack(ShareStatus.SUCCESS);
        }

        private void OnShareFailed(int code, string errMsg)
        {
            Log.Debug(Tag, "分享失败 OnShareFailed - code: " + code);
            Log.Debug(Tag, "分享失败 OnShareFailed - errMsg: " + errMsg);
            Wb.SocialManager.Instance.ShareAppMessageCallBack(ShareStatus.FAIL);
        }
        
        public override void ShareAppMessage(string shareName, string userData)
        {
            Log.Debug(Tag, "分享 ShareAppMessage - shareName: " + shareName);
            Log.Debug(Tag, "分享 ShareAppMessage - userData: " + userData);
            var item = Wb.CoreManager.Instance.GetSharePlacement(shareName);
            var shareParam = new ShareParam();
            if (item != null)
            {
                Log.Warning(Tag, " ShareAppMessage 获取策略配置成功~ item.title: " + item.title);
                shareParam.templateId = item.imageNumber;

                if ((item.param1.Contains("&") || item.param1.Contains("=")) && item.param1.Trim().Length > 0)
                {
                    if ((userData.Contains("&") || userData.Contains("=")) && userData.Trim().Length > 0)
                    {
                        shareParam.query = item.param1 + "&" + userData;
                    }
                    else
                    {
                        shareParam.query = item.param1;
                    }
                }
                else if ((userData.Contains("&") || userData.Contains("=")) && userData.Trim().Length > 0)
                {
                    shareParam.query = userData;
                }
            }
            else
            {
                Log.Warning(Tag, " ShareAppMessage 未获取到策略配置，使用默认分享~");
                shareParam.templateId = "";
                shareParam.query = userData;
            }
            
            Log.Debug(Tag,"ShareAppMessage 分享数据：" + Wb.LitJson.JsonMapper.ToJson(shareParam));
            Wb.TjManager.Instance.TJCustomEvent("onShare",  Wb.LitJson.JsonMapper.ToJson(shareParam));
            KS.Share(shareParam, OnShareSuccess, OnShareFailed);
        }

        public override void OnShareAppMessage(string shareName, string userData)
        {
            Log.Warning(Tag, "OnShareAppMessage 不支持分享");
        }

        public override void GetUserInfo(int type)
        {
            Log.Debug(Tag, "不支持获取用户的基本信息或特殊信息");
        }
    }
}
#endif
