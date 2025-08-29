#if DY_MINI_GAME
using System.Collections.Generic;
using StarkSDKSpace;
using StarkSDKSpace.UNBridgeLib.LitJson;
using Wb.Extend;

namespace Wb
{
    class SocialDy : SocialBase
    {
        private const string Tag = "Social";

        public override void init()
        {

        }

        private void OnShareSuccess(Dictionary<string, object> result)
        {
            Log.Debug(Tag, "分享成功 OnShareSuccess ");
            Wb.SocialManager.Instance.ShareAppMessageCallBack(ShareStatus.SUCCESS);
        }

        private void OnShareFailed(string errMsg)
        {
            Log.Debug(Tag, "分享失败 OnShareFailed - errMsg: " + errMsg);
            Wb.SocialManager.Instance.ShareAppMessageCallBack(ShareStatus.FAIL);
        }

        private void OnShareCancelled()
        {
            Log.Debug(Tag, "分享取消 OnShareCancelled");
            Wb.SocialManager.Instance.ShareAppMessageCallBack(ShareStatus.CANCEL);
        }

        public override void ShareAppMessage(string shareName, string userData)
        {
            if (CanIUse.StarkShare.ShareAppMessage)
            {
                var item = Wb.CoreManager.Instance.GetSharePlacement(shareName);
                var data = new JsonData();
                if (item != null)
                {
                    Log.Warning(Tag, " ShareAppMessage 获取策略配置成功~ item.title: " + item.title);
                    data["channel"] = "invite";
                    data["templateId"] = item.imageNumber;
                    data["desc"] = item.title;
                    data["title"] = item.title;
                    data["imageUrl"] = item.imageUrl;
                    if ((item.param1.Contains("&") || item.param1.Contains("=")) && item.param1.Trim().Length > 0)
                    {
                        if ((userData.Contains("&") || userData.Contains("=")) && userData.Trim().Length > 0)
                        {
                            data["query"] = item.param1 + "&" + userData;
                        }
                        else
                        {
                            data["query"] = item.param1;
                        }
                    }
                    else if ((userData.Contains("&") || userData.Contains("=")) && userData.Trim().Length > 0)
                    {
                        data["query"] = userData;
                    }

                    data["extra"] = item.param2;
                }
                else
                {
                    Log.Warning(Tag, " ShareAppMessage 未获取到策略配置，使用默认分享~");
                    data["channel"] = "invite";
                    data["query"] = userData;
                }

                // Log.Debug(Tag,"ShareAppMessage 分享数据：" + data.ToJson());
                StarkSDK.API.GetStarkShare().ShareAppMessage(OnShareSuccess, OnShareFailed, OnShareCancelled, data);
                Wb.TjManager.Instance.TJCustomEvent("onShare", data.ToJson());
            }
            else
            {
                Log.Warning(Tag, "ShareAppMessage 版本过低不支持分享");
            }
        }

        public override void OnShareAppMessage(string shareName, string userData)
        {
            if (CanIUse.StarkShare.OnShareAppMessage)
            {
                StarkSDK.API.GetStarkShare().OnShareAppMessage((res) =>
                {
                    var channel = res.channel;
                    var item = Wb.CoreManager.Instance.GetSharePlacement(shareName);
                    var data = new JsonData();
                    if (item != null)
                    {
                        data["channel"] = "invite";
                        data["templateId"] = item.imageNumber;
                        data["desc"] = item.title;
                        data["title"] = item.title;
                        data["imageUrl"] = item.imageUrl;
                        if ((item.param1.Contains("&") || item.param1.Contains("=")) && item.param1.Trim().Length > 0)
                        {
                            if ((userData.Contains("&") || userData.Contains("=")) && userData.Trim().Length > 0)
                            {
                                data["query"] = item.param1 + "&" + userData;
                            }
                            else
                            {
                                data["query"] = item.param1;
                            }
                        }
                        else if ((userData.Contains("&") || userData.Contains("=")) && userData.Trim().Length > 0)
                        {
                            data["query"] = userData;
                        }

                        data["extra"] = item.param2;
                    }
                    else
                    {
                        data["channel"] = "invite";
                        data["query"] = userData;
                    }

                    // Log.Debug(Tag,"OnShareAppMessage 分享数据：" + data.ToJson());
                    Wb.TjManager.Instance.TJCustomEvent("onShare", data.ToJson());
                    return new StarkShare.ShareParam(data, OnShareSuccess, OnShareFailed, OnShareCancelled);
                });
            }
            else
            {
                Log.Warning(Tag, "OnShareAppMessage 版本过低不支持分享");
            }
        }

        public override void GetUserInfo(int type)
        {

            if (!CanIUse.StarkAccount.GetScUserInfo)
            {
                Log.Debug(Tag, "不支持获取已登录用户的基本信息或特殊信息");
                SocialManager.Instance.GetUserInfoCallBack("false");
                return;
            }

            StarkSDK.API.GetAccountManager().GetScUserInfo(
                (ref ScUserInfo scUserInfo) =>
                {
                    Log.Debug(Tag, $"GetScUserInfo info: {Wb.LitJson.JsonMapper.ToJson(scUserInfo)}");
                    SocialManager.Instance.GetUserInfoCallBack($"{Wb.LitJson.JsonMapper.ToJson(scUserInfo)}#true");
                },
                (errMsg) =>
                {
                    Log.Debug(Tag, $"GetScUserInfo fail: {errMsg}");
                    if (!CanIUse.StarkAccount.OpenSettingsPanel)
                    {
                        Log.Debug(Tag, "不支持主动打开获取用户信息的授权界面");
                        SocialManager.Instance.GetUserInfoCallBack("false");
                        return;
                    }

                    StarkSDK.API.GetAccountManager().OpenSettingsPanel(
                        au =>
                        {
                            Log.Debug(Tag, $"OpenSettingsPanel info new auth: {au}");
                            if (au)
                            {
                                StarkSDK.API.GetAccountManager().GetScUserInfo(
                                    (ref ScUserInfo scUserInfo) =>
                                    {
                                        Log.Debug(Tag, $"GetScUserInfo info: {Wb.LitJson.JsonMapper.ToJson(scUserInfo)}");
                                        SocialManager.Instance.GetUserInfoCallBack($"{Wb.LitJson.JsonMapper.ToJson(scUserInfo)}#true");
                                    },
                                    errMsg2 =>
                                    {
                                        Log.Debug(Tag, $"GetScUserInfo fail: {errMsg2}");
                                        SocialManager.Instance.GetUserInfoCallBack("false");
                                    });
                            }
                            else
                            {
                                SocialManager.Instance.GetUserInfoCallBack("false");
                            }
                        },
                        errMsg2 =>
                        {
                            Log.Debug(Tag, $"OpenSettingsPanel fail: {errMsg2}");
                            SocialManager.Instance.GetUserInfoCallBack("false");
                        });
                });
        }
    }
}
#endif
