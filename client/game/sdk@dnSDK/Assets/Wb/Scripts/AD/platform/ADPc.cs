#if UNITY_EDITOR
using System;
using UnityEngine;
namespace Wb
{
#if DY_MINI_GAME
using StarkSDKSpace.UNBridgeLib.LitJson;
#else
using LitJson;
#endif
    public enum BannerDPS { DP_100 = 1, DP_80 = 2, DP_50 = 3 }

    public class ADPc : ADBase
    {
        public static bool IsSimulated = true;
        public static BannerDPS BannerDp = BannerDPS.DP_100;
        private int click_count = 0;

        public override void OpenAd(string adName)
        {
#if UNITY_EDITOR
            if (IsSimulated)
                AdItem.Create(adName);
            else
                AdItem.Succ(adName);
#endif
        }
        public override bool IsAdReady(string adName)
        {
            return true;
        }
        public override void CloseAd(string adName)
        {
#if UNITY_EDITOR
            if (IsSimulated)
                AdItem.Succ(adName);
#endif
        }
        public override void OpenYsAd(string adName, int width, int height, int x, int y)
        {
#if UNITY_EDITOR
            if (IsSimulated)
                AdItem.Create(adName, width, height, x, y);
            else
                AdItem.Succ(adName);
#endif
        }

        public override void SetIsShowPcAd(bool isShow)
        {
            IsSimulated = isShow;
        }

        public override string GetNativeData(string posName)
        {
            var info = new JsonData();
            info["id"] = posName;
            info["title"] = "标题";
            info["desc"] = "描述";
            info["button"] = "按钮文字";
            return Wb.ToolManager.Instance.HexUnicodeToStr(info.ToJson());
        }
        
        public override void ShowMsgAD(string posName, string rectInfo)
        {
#if UNITY_EDITOR
            var info = JsonMapper.ToObject(rectInfo);
            //嵌入式广告显示区域
            AdItem.Create(posName, Int32.Parse(info["showRect"]["w"].ToString()), Int32.Parse(info["showRect"]["h"].ToString()), Int32.Parse(info["showRect"]["x"].ToString()), Int32.Parse(info["showRect"]["y"].ToString()), 1);
            //按钮点击区域
            var clickRect = info["clickRect"];
            click_count = clickRect.Count;
            for (int i = 0; i < clickRect.Count; i++)
            {
                AdItem.Create("button_click_" + i, Int32.Parse(clickRect[i]["w"].ToString()), Int32.Parse(clickRect[i]["h"].ToString()), Int32.Parse(clickRect[i]["x"].ToString()), Int32.Parse(clickRect[i]["y"].ToString()), 1);
            }
#endif
        }

        public override void CloseMSGAD(string posName)
        {
#if UNITY_EDITOR
            if (AdItem.GetItemsCount() == 0)
            {
                return;
            }

            ResponseDialog.ShowResponseDialog("模拟嵌入式广告回调", (ret, info) =>
            {
                if (ret)
                {
                    AdItem.Succ(posName);
                }
                else
                {
                    AdItem.Fail(posName);
                }
                for (int i = 0; i < click_count; i++)
                {
                    AdItem.Remove("button_click_" + i);
                }
                click_count = 0;
            });
#endif
        }

        /// <summary>
        /// 设置唤醒时是否显示广告状态,设置的状态不会保存在本地。每次设置需主动调用
        /// </summary>
        /// <param name="isHide">true隐藏；false显示</param>
        public override void SetHideAdFlag(bool isHide)
        {
            int status = isHide ? 1 : 0;
            PlayerPrefs.SetInt("setHideAdFlag", status);
        }


        /// <summary>
        /// 获取唤醒时是否显示广告状态
        /// </summary>
        /// <returns>true隐藏；false显示</returns>
        public override bool GetHideAdFlag()
        {
            int status = PlayerPrefs.GetInt("setHideAdFlag");
            return (status != 1 ? false : true);
        }

        /// <summary>
        /// 打开自动弹出广告
        /// </summary>
        /// <param name="pos"></param>
        public override void OpenAutoPos(string pos)
        {

        }

        /// <summary>
        /// 关闭自动弹出广告
        /// </summary>
        /// <param name="pos"></param>
        public override void CloseAutoPos(string pos)
        {

        }

        /// <summary>
        /// 获取banner高度
        /// </summary>
        /// <returns></returns>
        public override int GetBannerHeight(string pos)
        {
            return 150;
        }
    }
}
#endif
