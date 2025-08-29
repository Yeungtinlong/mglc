#if UNITY_EDITOR
using System;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.UI;
using UnityEditor;

namespace Wb
{
    public class AdItem : MonoBehaviour
    {
        const string PREFAB_PATH = "Assets/Wb/Prefabs/adItem/AdItem.prefab";
        static Dictionary<string, AdItem> items = new Dictionary<string, AdItem>();
        public static void Create(string adName)
        {
            if (items.ContainsKey(adName)) return;
            var item = Instantiate(AssetDatabase.LoadAssetAtPath<AdItem>(PREFAB_PATH));
            item.gameObject.name = string.Format("AdItem - {0}", adName);
            item.create(adName);
            DontDestroyOnLoad(item.gameObject);
            items[adName] = item;

        }
        public static void Create(string adName, int width, int height, int x, int y, int adType = 0)
        {
            if (items.ContainsKey(adName)) return;
            var item = Instantiate(AssetDatabase.LoadAssetAtPath<AdItem>(PREFAB_PATH));
            item.gameObject.name = string.Format("AdItem - {0}", adName);
            item.create(adName, width, height, x, y, adType);
            DontDestroyOnLoad(item.gameObject);
            items[adName] = item;
        }
        public static void Fail(string adName)
        {
            var adType = 0;
            AdItem item;
            if (items.TryGetValue(adName, out item))
            {
                adType = item.adType;
                Destroy(item.gameObject);
                items.Remove(adName);
            }
            if (adType == 0)
            {
                var json = "{\"palatformName\":\"dnwx\",\"msg\":\"自渲染插屏广告打开失败\",\"adName\":\"" + adName + "\",\"adType\":\"natPlaque\",\"adResult\":1,\"code\":3,\"ecpm\":1000000,\"isPlayAgain\":1,\"tradeId\":\"16384281482611\",\"sid\":\"dnwx_natPlaque_13665_sky\",\"openType\":\"plaque\",\"status\":6}";
                ADManager.Instance.VideoCallBack(json);
            }
            else
            {
                var json = "{\"msg\":\"信息流自渲染广告关闭失败\",\"adName\":\"" + adName + "\",\"code\":3,\"isPlayAgain\":1,\"rewardStatus\":1,\"sid\":\"GDT_msg_13665_test\",\"openType\":\"msg\",\"palatformName\":\"GDT\",\"adType\":\"msg\",\"adResult\":1,\"ecpm\":10000,\"tradeId\":\"16406861655907\",\"status\":8}";
                ADManager.Instance.MsgCallBack(json);
            }
        }
        public static void Succ(string adName)
        {
            var adType = 0;
            AdItem item;
            if (items.TryGetValue(adName, out item))
            {
                adType = item.adType;
                Destroy(item.gameObject);
                items.Remove(adName);
            }
            if (adType == 0)
            {
                var json = "{\"palatformName\":\"dnwx\",\"msg\":\"自渲染插屏广告打开成功\",\"adName\":\"" + adName + "\",\"adType\":\"natPlaque\",\"adResult\":0,\"code\":3,\"ecpm\":1000000,\"isPlayAgain\":1,\"tradeId\":\"16384281482611\",\"sid\":\"dnwx_natPlaque_13665_sky\",\"openType\":\"plaque\",\"status\":6}";
                ADManager.Instance.VideoCallBack(json);
            }
            else
            {
                var json = "{\"msg\":\"信息流自渲染广告关闭成功\",\"adName\":\"" + adName + "\",\"code\":3,\"isPlayAgain\":1,\"rewardStatus\":0,\"sid\":\"GDT_msg_13665_test\",\"openType\":\"msg\",\"palatformName\":\"GDT\",\"adType\":\"msg\",\"adResult\":0,\"ecpm\":10000,\"tradeId\":\"16406861655907\",\"status\":8}";
                ADManager.Instance.MsgCallBack(json);
            }
        }
        
        public static void NotReady(string adName)
        {
            var adType = 0;
            AdItem item;
            if (items.TryGetValue(adName, out item))
            {
                adType = item.adType;
                Destroy(item.gameObject);
                items.Remove(adName);
            }
            if (adType == 0)
            {
                var json = "{\"palatformName\":\"dnwx\",\"msg\":\"广告未准备好\",\"adName\":\"" + adName + "\",\"adType\":\"natPlaque\",\"adResult\":-1,\"code\":3,\"ecpm\":1000000,\"isPlayAgain\":1,\"tradeId\":\"16384281482611\",\"sid\":\"dnwx_natPlaque_13665_sky\",\"openType\":\"plaque\",\"status\":6}";
                ADManager.Instance.VideoCallBack(json);
            }
            else
            {
                var json = "{\"msg\":\"广告未准备好\",\"adName\":\"" + adName + "\",\"code\":3,\"isPlayAgain\":1,\"rewardStatus\":1,\"sid\":\"GDT_msg_13665_test\",\"openType\":\"msg\",\"palatformName\":\"GDT\",\"adType\":\"msg\",\"adResult\":-1,\"ecpm\":10000,\"tradeId\":\"16406861655907\",\"status\":8}";
                ADManager.Instance.MsgCallBack(json);
            }
        }

        public static void Remove(string adName)
        {
            AdItem item;
            if (!items.TryGetValue(adName, out item)) return;
            Destroy(item.gameObject);
            items.Remove(adName);
        }

        public static int GetItemsCount()
        {
            return items.Count;
        }


        //enum DPS { DP_100 = 1, DP_80 = 2, DP_50 = 3 }
        /// <summary>
        /// 对于750x1334分辨率，DP100的高度是280，
        /// </summary>
        Dictionary<BannerDPS, float> heights = new Dictionary<BannerDPS, float> { { BannerDPS.DP_100, 280 }, { BannerDPS.DP_80, 214 }, { BannerDPS.DP_50, 140 } };
        Vector2 defScreenSize = new Vector2(750, 1334);

        [SerializeField]
        CanvasScaler canvasScaler;
        [SerializeField]
        RectTransform area;
        [SerializeField]
        GameObject objResults;
        [SerializeField]
        Toggle adSucc;
        [SerializeField]
        Toggle adFail;
        [SerializeField]
        Toggle adNotReady;
        [SerializeField]
        Text txtAdName;
        [SerializeField] BannerDPS dp = BannerDPS.DP_100;

        public GameObject closeBtn;

        public GameObject tipTxt;
        public string adName = "banner";

        public int width = 0;
        public int height = 0;
        public int x = 0;
        public int y = 0;

        bool isFullScreen = false;


        public int adType = 0; // 0普通广告；1嵌入式广告

        void init()
        {
            adFail.isOn = false;
            adNotReady.isOn = false;
            adSucc.isOn = true;
            canvasScaler.referenceResolution = new Vector2(Screen.width, Screen.height);
        }

        void initAdItem()
        {
            init();
            objResults.SetActive(true);
            area.anchoredPosition = Vector2.zero;
            area.sizeDelta = new Vector2(Screen.width, Screen.height); // 宽，高
        }
        void initAdItem(int width, int height, int x, int y)
        {
            init();
            //为了在inspector中观察到参数
            this.width = width;
            this.height = height;
            this.x = x;
            this.y = y;

            objResults.SetActive(false);
            area.anchoredPosition = new Vector2(x, -y);
            area.sizeDelta = new Vector2(width, height);
            closeBtn.SetActive(adType == 0);
        }
        void create(string adName, int adType = 0)
        {
            if ("banner" == adName)
            {
                dp = ADPc.BannerDp;
                var bannerHeight = (int)getBannerHeight();
                create(adName, Screen.width, bannerHeight, 0, Screen.height - bannerHeight);
                return;
            }
            this.adType = adType;
            isFullScreen = true;
            this.adName = adName;
            txtAdName.text = adName;
            initAdItem();
        }
        void create(string adName, int width, int height, int x, int y, int adType = 0)
        {
            this.adType = adType;
            isFullScreen = false;
            this.adName = adName;
            txtAdName.text = adName;
            initAdItem(width, height, x, y);
        }
        public void onClick_Close()
        {
            if (adSucc.isOn) Succ(adName);
            else if (adNotReady.isOn) NotReady(adName);
            else Fail(adName);
        }

        float getBannerHeight()
        {
            //根据长宽比，看是否
            if (Screen.width > Screen.height * defScreenSize.x / defScreenSize.y)
            {
                //比预定尺寸宽，按照高度计算
                return heights[dp] * Screen.height / defScreenSize.y;
            }
            else
            {
                //长屏，按照宽度计算
                return heights[dp] * Screen.width / defScreenSize.x;
            }
        }

        private void Update()
        {
            // if (adName == "banner")
            // {
            //     int bannerHeight = (int)getBannerHeight();
            //     initAdItem(Screen.width, bannerHeight, 0, Screen.height - bannerHeight);
            // }
        }
    }
}
#endif
