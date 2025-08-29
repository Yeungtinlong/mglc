
using System;
using System.Collections;
using System.Collections.Generic;
using UnityEngine;
using Wb.Extend;
#if DY_MINI_GAME
using StarkSDKSpace;
#endif

#if KS_MINI_GAME
using com.kwai.mini.game;
#endif

namespace Wb
{
    public enum ADResult
    {
        NotReady = -1,
        Success = 0,
        Failed = 1
    }
    /// <summary>
    /// 
    /// </summary>
    public enum ADRewardStatus
    {
        /*
        * 无激励
        */
        NoReward = 0,
        /*
        * 插屏转视频（gdt)
        */
        Plaque = 1,
        /*
        * 分阶段奖励（快手） 第一阶段
        */
        Stage1 = 2,
        /*
        * 分阶段奖励（快手） 第二阶段
        */
        Stage2 = 3,
        /*
        * 分阶段奖励（快手） 第三阶段
        */
        Stage3 = 4
    }

    public enum CoolSplash
    {
        Show = 0,
        Error = 1,
        Close = 2,
        Loading = 3,
        OpenSuccess = 4,
        OpenFail = 5
    }

    [Serializable]
    public class Error
    {
        /// <summary>
        /// 微信小游戏错误提示
        /// </summary>
        public string errMsg = "";
        /// <summary>
        /// 微信小游戏错误码
        /// </summary>
        public string errCode = "";
        /// <summary>
        /// 微信小游戏错误码
        /// </summary>
        public string err_code = "";
        public string GetErrMsg() { return errMsg; }
        public string GetErrCode() { return err_code.Length > 0 ? err_code : errCode; }
        public override string ToString() { return JsonUtility.ToJson(this); }
    }

    [Serializable]
    public class ADParam
    {
        public string palatformName = "";
        public string user_option = "0"; //非用户级ecpm
        public string msg = "";
        public string adName = "";
        public string adPos = "";
        public string adType = "";
        public string adSourceType = "";
        public int adResult = 1; //广告打开结果 成功：0，失败 1
        public int code = 0;
        public int ecpm = 0;
        public int isPlayAgain = 1; //广告是否多看一次 是：非1，否 1
        public int rewardStatus = 0; //获取额外激励类型
        public string tradeId = "";
        public string sid = "";
        public string openType = "";
        public int status = 0;
        public string GetPositionName() { return adName; }
        public ADResult GetResult()
        {
            switch (adResult)
            {
                case 0:
                    return ADResult.Success;
                case 1:
                    return ADResult.Failed;
                default:
                    return ADResult.NotReady;
            }
        }
        public int GetEcpm() { return ecpm; }
        public string GetSid() { return sid; }
        public string GetAgentName() { return palatformName; }
        public string GetOpenType() { return openType; }
        public string GetTradeId() { return tradeId; }
        public bool GetIsPlayAgain() { return (isPlayAgain > 1 ? true : false); }
        public ADRewardStatus GetRewardStatus()
        {
            switch (rewardStatus)
            {
                case 1:
                    return ADRewardStatus.Plaque;
                case 2:
                    return ADRewardStatus.Stage1;
                case 3:
                    return ADRewardStatus.Stage2;
                case 4:
                    return ADRewardStatus.Stage3;
                default:
                    return ADRewardStatus.NoReward;
            }
        }
        public Error error;
        public override string ToString() { return JsonUtility.ToJson(this); }
    }

    // [Extend.MonoSingletonPath("[Framework]/ADManager")]
    public class ADManager : Extend.MonoSingleton<ADManager, ADBase>, Extend.SingletonInterface<ADManager>
    {
        public delegate void ADCallback(ADResult result, ADParam param);
        private Dictionary<string, ADCallback> callFunDt = new Dictionary<string, ADCallback>();
        private Action<string> adClickFun = null;
        public delegate void AdStartCallback(bool playEnable, string adName);
        private Dictionary<string, AdStartCallback> callOnShowFunDt = new Dictionary<string, AdStartCallback>();
        private Dictionary<string, ADCallback> msgCallFunDt = new Dictionary<string, ADCallback>();

        public delegate void CoolSplashDelegate(CoolSplash status, string info);
        CoolSplashDelegate coolSplashCallBack = null;
        
        private const string Tag = "AD";

        public void init()
        {
            if (mInterface == null)
            {
#if UNITY_EDITOR
                mInterface = new ADPc();
#elif DY_MINI_GAME
               mInterface = new ADDy();
#elif KS_MINI_GAME
                mInterface = new ADKs();
#elif UNITY_WEBGL
                mInterface = new ADWeb();
#else
                mInterface = new ADPc();
#endif
                mInterface.init();
            }
        }


        private void AddCallBackFun(string positionName, ADCallback callBackFun)
        {

            if (callBackFun == null) throw new Exception("AddCallBackFun callBackFun is null !");

            if (callFunDt.ContainsKey(positionName)) callFunDt[positionName] += callBackFun;
            else callFunDt.Add(positionName, callBackFun);
        }

        private void AddPlayCallBackFun(string positionName, AdStartCallback callBackFun)
        {
            if (callBackFun == null) throw new Exception("AddCallBackFun callBackFun is null !");

            if (callOnShowFunDt.ContainsKey(positionName)) callOnShowFunDt[positionName] += callBackFun;
            else callOnShowFunDt.Add(positionName, callBackFun);
        }
        /// <summary>
        /// 打开广告
        /// </summary>
        /// <param name="adName">广告位名称</param>
        /// <param name="callBackFun">广告关闭回调</param>
        /// <param name="adStartFun">广告播放状态回调</param>
        public void OpenAd(string adName, ADCallback callBackFun = null)
        {
            Wb.Extend.Log.Debug("ADManger OpenAd : " + adName);
            // 不判断banner是否有配置，直接打开
            if (!IsAdReady(adName) && !adName.Equals("banner"))
            {
                if (callBackFun != null) { callBackFun(ADResult.NotReady, null); }
                return;
            }
            if (callBackFun != null)
            {
                // 修复连续打开广告，修改音效状态bug
                if (!AudioListener.pause)
                {
                    Extend.Sound.SoundMute();
                }
                AddCallBackFun(adName, callBackFun);
            }
            mInterface.OpenAd(adName);
        }

        /// <summary>
        /// 打开激励视频再得广告
        /// </summary>
        /// <param name="adName"></param>
        /// <param name="multiton"></param>
        /// <param name="multitonRewardMsg"></param>
        /// <param name="multitonRewardTime"></param>
        /// <param name="progressTip"></param>
        /// <param name="callBackFun"></param>
        public void OpenAd(string adName, bool multiton, string[] multitonRewardMsg, int multitonRewardTime, bool progressTip, ADCallback callBackFun = null)
        {
            Wb.Extend.Log.Debug("ADManger OpenAd : " + adName);
            // 不判断banner是否有配置，直接打开
            if (!IsAdReady(adName) && !adName.Equals("banner"))
            {
                if (callBackFun != null) { callBackFun(ADResult.NotReady, null); }
                return;
            }
            if (callBackFun != null)
            {
                // 修复连续打开广告，修改音效状态bug
                if (!AudioListener.pause)
                {
                    Extend.Sound.SoundMute();
                }
                AddCallBackFun(adName, callBackFun);
            }
            
            mInterface.OpenAd(adName, multiton, multitonRewardMsg, multitonRewardTime, progressTip);
        }

        Canvas FindRootCanvas(RectTransform rect)
        {
            if (rect == null) return null;
            var canvas = rect.GetComponent<Canvas>();
            if (canvas) return canvas.rootCanvas;
            return rect.parent ? FindRootCanvas(rect.parent.GetComponent<RectTransform>()) : null;
        }

        private void ConvertNativeParam(RectTransform rect, ref float x, ref float y, ref float width, ref float height, ref float winWidth, ref float winHeight)
        {
            var canvas = FindRootCanvas(rect);
            if (canvas == null) return;

            var canvasRect = canvas.GetComponent<RectTransform>();
            var temp = new GameObject("temp", typeof(RectTransform)).GetComponent<RectTransform>();
            temp.SetParent(canvasRect);
            temp.pivot = Vector2.zero;
            temp.anchorMin = Vector2.zero;
            temp.anchorMax = Vector2.zero;
            temp.anchoredPosition = Vector2.zero;
            temp.localScale = Vector3.one;
            temp.sizeDelta = canvasRect.sizeDelta;
            var bs0 = RectTransformUtility.CalculateRelativeRectTransformBounds(rect, rect);
            var bs1 = RectTransformUtility.CalculateRelativeRectTransformBounds(rect, temp);
            Destroy(temp.gameObject);
            winWidth = bs1.size.x;
            winHeight = bs1.size.y;
            width = bs0.size.x;
            height = bs0.size.y;
            x = bs0.min.x - bs1.min.x;
            y = bs1.max.y - bs0.max.y;
            Wb.Extend.Log.Debug("ConvertNativeParam: " + "width:" + width + " height:" + height + " x:" + x + " y:" + y + " winWidth:" + winWidth + " winHeight:" + winHeight);
        }

        // 打开原生广告, rect 锚点为中心
        [System.Obsolete("current func is obsoleted ,please use openYsAd instead")]
        public void OpenNativeAd(RectTransform rect, string adName = "yuans")
        {
            float width = 0, height = 0, x = 0, y = 0, winWidth = 0, winHeight = 0;
            ConvertNativeParam(rect, ref x, ref y, ref width, ref height, ref winWidth, ref winHeight);
            OpenAd(adName, width, height, x, y, winWidth, winHeight);
        }

        /// <param name="adName"></param>
        /// <param name="width">显示区域宽</param>
        /// <param name="height">显示区域高</param>
        /// <param name="x">以屏幕的左上角为原点的x</param>
        /// <param name="y">以屏幕的左上角为原点的y</param>
        /// <param name="winSizeW">屏幕宽</param>
        /// <param name="winSizeH">屏幕高</param>
        [System.Obsolete("current func is obsoleted ,please use OpenYsAd instead")]
        public void OpenAd(string adName, float width, float height, float x, float y, float winSizeW, float winSizeH)
        {
            Wb.Extend.Log.Debug(string.Format("winSizeW:{0} winSizeH:{1}", winSizeW, winSizeH));
            var scaleW = Screen.width / winSizeW;
            var scaleH = Screen.height / winSizeH;
            var w = width * scaleW;
            var h = height * scaleH;

            var px = x * scaleW;
            var py = y * scaleH;

            Wb.Extend.Log.Debug(string.Format(" w: {0}  h:{1}  x:{2}  y:{3}, {4},{5}", (int)w, (int)h, (int)px, (int)py, Screen.width, Screen.height));
            OpenAd(adName, (int)w, (int)h, (int)px, (int)py);//OpenYsAd
        }

        // 打开原生广告, rect 锚点为中心
        public void OpenYsAd(RectTransform rect, string adName = "yuans")
        {
            float width = 0, height = 0, x = 0, y = 0, winWidth = 0, winHeight = 0;
            ConvertNativeParam(rect, ref x, ref y, ref width, ref height, ref winWidth, ref winHeight);
            OpenYsAd(adName, width, height, x, y, winWidth, winHeight);
        }

        public void OpenYsAd(string adName, float width, float height, float x, float y, float winSizeW, float winSizeH)
        {
            Wb.Extend.Log.Debug(string.Format("winSizeW:{0} winSizeH:{1}", winSizeW, winSizeH));
            var scaleW = Screen.width / winSizeW;
            var scaleH = Screen.height / winSizeH;
            var w = width * scaleW;
            var h = height * scaleH;

            var px = x * scaleW;
            var py = y * scaleH;

            Wb.Extend.Log.Debug(string.Format("openYsAd: w: {0}  h:{1}  x:{2}  y:{3}, {4},{5}", (int)w, (int)h, (int)px, (int)py, Screen.width, Screen.height));
            OpenYsAd(adName, (int)w, (int)h, (int)px, (int)py);//
        }

        [System.Obsolete("此方法已过时，请使用OpenYsAd替代")]
        public void OpenAd(string adName, int pxWidth, int pxHeight, int pxX, int pxY)
        {
            mInterface.OpenAd(adName, pxWidth, pxHeight, pxX, pxY);
        }

        public void OpenYsAd(string adName, int pxWidth, int pxHeight, int pxX, int pxY)
        {
            mInterface.OpenYsAd(adName, pxWidth, pxHeight, pxX, pxY);
        }

        public void CloseAd(string adName)
        {
            Wb.Extend.Log.Debug("ADManger CloseAd : " + adName);

            if (ysEnumDics.ContainsKey(adName))
            {
                StopCoroutine(ysEnumDics[adName]);
                ysEnumDics.Remove(adName);
            }

            mInterface.CloseAd(adName);
        }

        public bool IsAdReady(string adName)
        {
            return Application.platform == RuntimePlatform.WindowsEditor || mInterface.IsAdReady(adName);
        }

        public bool IsAdBeOpenInLevel(string adName, int level)
        {
            return mInterface.IsAdBeOpenInLevel(adName, level);
        }

        public void VideoCallBack(string param)
        {
            Wb.Extend.Log.Debug("ADManager VideoCallBack param = " + param);
            if (!(string.IsNullOrEmpty(param) || param.Trim().Length == 0))
            {
                //兼容以前#分割的数据
                var paramStrList = param.Split('#');
                if (paramStrList.Length > 5)
                {
                    return;
                }
            }
            var resultParam = (string.IsNullOrEmpty(param) || param.Trim().Length == 0) ? new ADParam() : JsonUtility.FromJson<ADParam>(param);
            var positionName = resultParam.GetPositionName();
            Wb.Extend.Log.Debug("ADManager positionName = " + positionName);
            var result = resultParam.GetResult();
            if (!callFunDt.ContainsKey(positionName)) return;
            Wb.Extend.Log.Debug("ADManager ecpm = " + resultParam.GetEcpm());
            Extend.Sound.SoundOpen();
            callFunDt[positionName](result, resultParam);
            Wb.Extend.Log.Debug("ADManager openType = " + resultParam.GetOpenType());
            callFunDt[positionName] = null;
            callFunDt.Remove(positionName);
        }


        public string GetAdPositionParam(string positionName, string param)
        {
            return mInterface.GetAdPositionParam(positionName, param);
        }

        public bool IsAdTypeExist(string positionName)
        {
            return mInterface.IsAdTypeExist(positionName);
        }

        public int GetVideoLimitOpenNum()
        {
            return mInterface.GetVideoLimitOpenNum();
        }

        public void AdClicked(string positionName)
        {
            if (adClickFun != null) adClickFun(positionName);
        }

        public void RegisterAdClickedCallFun(Action<string> action)
        {
            adClickFun = action;
        }

        public void UnRegisterAdClickedCallFun()
        {
            adClickFun = null;
        }

        private Dictionary<string, IEnumerator> ysEnumDics = new Dictionary<string, IEnumerator>();

        private IEnumerator ExecuteWhenAdReady(string positionName, Action callback)
        {
            while (!Wb.ADManager.Instance.IsAdReady(positionName))
            {
                yield return new WaitForSeconds(1);
            }
            Wb.Extend.Log.Debug("ExecuteWhenAdReady callback");
            callback();
        }

        public void OpenYsAdWhenReady(RectTransform rect, string positionName)
        {
            if (ysEnumDics.ContainsKey(positionName))
            {
                Debug.LogWarning("Don't open same positionName repeated!");
                return;
            }

            var e = ExecuteWhenAdReady(positionName, () =>
            {
                OpenYsAd(rect, positionName);
                if (ysEnumDics.ContainsKey(positionName))
                {
                    ysEnumDics.Remove(positionName);
                }
            });
            ysEnumDics.Add(positionName, e);
            StartCoroutine(e);
        }

        public void OpenYsAdWhenReady(string positionName, float width, float height, float x, float y, float winSizeW, float winSizeH)
        {
            if (ysEnumDics.ContainsKey(positionName))
            {
                Wb.Extend.Log.Debug("Don't open same positionName repeated!");
                return;
            }

            var e = ExecuteWhenAdReady(positionName, () =>
            {
                OpenYsAd(positionName, width, height, x, y, winSizeW, winSizeH);
                if (ysEnumDics.ContainsKey(positionName))
                {
                    ysEnumDics.Remove(positionName);
                }
            });
            ysEnumDics.Add(positionName, e);
            StartCoroutine(e);
        }

        public void SetIsShowPcAd(bool isShow)
        {
            if (mInstance != null)
            {
                mInterface.SetIsShowPcAd(isShow);
            }
        }

        public void AdStart(string param)
        {
            Wb.Extend.Log.Debug("AdStart param = " + param);
            if (string.IsNullOrEmpty(param) || param.Trim().Length == 0)
            {
                return;
            }
            var paramStrList = param.Split(new char[] { '#' }, 2);
            if (paramStrList.Length <= 0)
            {
                return;
            }
            var result = paramStrList[0] == "true";
            var positionName = paramStrList[1];
            if (!callOnShowFunDt.ContainsKey(positionName)) return;
            callOnShowFunDt[positionName](result, positionName);
            callOnShowFunDt[positionName] = null;
            callOnShowFunDt.Remove(positionName);
        }

        /// <summary>
        /// 获取广告数据的接口
        /// </summary>
        /// <param name="adName">广告位名称</param>
        /// <returns></returns>
        public string GetNativeData(string adName)
        {
            return !IsAdReady(adName) ? null : mInterface.GetNativeData(adName);
        }

        /// <summary>
        /// 获取rect的json串
        /// </summary>
        /// <param name="rect"></param>
        /// <returns></returns>
        private string GetRectJson(RectTransform rect)
        {
            //整理rect数据为json
            Wb.Extend.Log.Debug("ADManger getRectJson : 整理rect数据为json");
            float width = 0, height = 0, x = 0, y = 0, winWidth = 0, winHeight = 0;
            ConvertNativeParam(rect, ref x, ref y, ref width, ref height, ref winWidth, ref winHeight);
            var scaleW = Screen.width / winWidth;
            var scaleH = Screen.height / winHeight;
            var w = width * scaleW;
            var h = height * scaleH;
            var px = x * scaleW;
            var py = y * scaleH;
            var json = "{\"w\":" + (int)w + ",\"h\":" + (int)h + ",\"x\":" + (int)px + ",\"y\":" + (int)py + "}";
            Wb.Extend.Log.Debug("ADManger getRectJson : " + json);
            return json;
        }

        /// <summary>
        /// 通知sdk展示广告
        /// </summary>
        /// <param name="adName">广告位</param>
        /// <param name="showRect">展示区域</param>
        /// <param name="clickRect">点击区域数组</param>
        /// <param name="callBackFun1">关闭广告回调</param>
        /// <param name="callBackFun2">打开成功失败回调</param>
        public void ShowMsgAD(string adName, RectTransform showRect, RectTransform[] clickRect, ADCallback callBackFun1 = null, ADCallback callBackFun2 = null)
        {
            Wb.Extend.Log.Debug("ADManger ShowMsgAD : " + adName);
            if (msgCallFunDt == null) throw new Exception("AddCallBackFun callBackFun is null !");
            if (msgCallFunDt.ContainsKey(adName)) msgCallFunDt[adName] += callBackFun1;
            else msgCallFunDt.Add(adName, callBackFun1);

            if (callBackFun2 != null)
            {
                AddCallBackFun(adName, callBackFun2);
            }
            
            //提前获取音效状态，关闭时恢复
            Extend.Sound.SoundStatus();

            var showInfo = GetRectJson(showRect);
            var clickInfo = "";
            foreach (var t in clickRect)
            {
                var str = GetRectJson(t);
                clickInfo = str + ",";
            }
            clickInfo = clickInfo.Substring(0, clickInfo.Length - 1);
            var json = "{\"showRect\":" + showInfo + ",\"clickRect\":[" + clickInfo + "]}";
            Wb.Extend.Log.Debug("ADManger ShowMsgAD json : " + json);
            mInterface.ShowMsgAD(adName, json);
        }

        /// <summary>
        /// 通知sdk关闭广告
        /// </summary>
        /// <param name="adName"></param>
        public void CloseMSGAD(string adName)
        {
            Wb.Extend.Log.Debug("ADManger CloseMSGAD : " + adName);
            mInterface.CloseMSGAD(adName);
        }

        /// <summary>
        /// 嵌入式广告播放回调
        /// </summary>
        /// <param name="param"></param>
        public void MsgCallBack(string param)
        {
            // {"msg":"信息流自渲染广告关闭成功","adName":"yuans","code":3,"isPlayAgain":1,"rewardStatus":0,"sid":"GDT_msg_13665_test","openType":"msg","palatformName":"GDT","adType":"msg","adResult":0,"ecpm":10000,"tradeId":"16406861655907","status":8}
            Wb.Extend.Log.Debug("ADManager MsgCallBack param = " + param);
            if (string.IsNullOrEmpty(param) || param.Trim().Length == 0)
            {
                return;
            }
            var resultParam = (string.IsNullOrEmpty(param) || param.Trim().Length == 0) ? new ADParam() : JsonUtility.FromJson<ADParam>(param);
            var positionName = resultParam.GetPositionName();
            var result = resultParam.GetResult();
            if (!msgCallFunDt.ContainsKey(positionName)) return;
            Extend.Sound.SoundOpen();
            msgCallFunDt[positionName](result, resultParam);
            msgCallFunDt[positionName] = null;
            msgCallFunDt.Remove(positionName);
        }

        /// <summary>
        /// 设置唤醒时是否显示广告状态,设置的状态不会保存在本地。每次设置需主动调用
        /// </summary>
        /// <param name="isHide">true隐藏；false显示</param>
        public void SetWakeAdFlag(bool isHide)
        {
            mInterface.SetHideAdFlag(isHide);
        }

        /// <summary>
        /// 获取唤醒时是否显示广告状态
        /// </summary>
        /// <returns>true隐藏；false显示</returns>
        public bool GetWakeAdFlag()
        {
            return mInterface.GetHideAdFlag();
        }

        /// <summary>
        /// 打开自动弹出广告
        /// </summary>
        /// <param name="adName"></param>
        public void OpenAutoPos(string adName)
        {
            mInterface.OpenAutoPos(adName);
        }

        /// <summary>
        /// 关闭自动弹出广告
        /// </summary>
        /// <param name="pos"></param>
        public void CloseAutoPos(string pos)
        {
            mInterface.CloseAutoPos(pos);
        }

        /// <summary>
        /// 获取banner高度
        /// </summary>
        /// <returns></returns>
        public int GetBannerHeight()
        {
            return mInterface.GetBannerHeight("banner");
        }

        public void SetCoolSplashCallBack(CoolSplashDelegate func) 
        {
            coolSplashCallBack = func;
        }

        public void CoolSplashCallBack(string param)
        {
            Wb.Extend.Log.Debug("ADManager CoolSplashCallBack param = " + param);
            if (string.IsNullOrEmpty(param) || param.Trim().Length == 0 || coolSplashCallBack == null) return;
            var paramStrList = param.Split(new char[] { '#' }, 2);
            if (paramStrList.Length <= 0) return;
            switch (paramStrList[0])
            {
                case "Loading":
                    coolSplashCallBack(CoolSplash.Loading, "");
                    break;
                case "OpenSuccess":
                    coolSplashCallBack(CoolSplash.OpenSuccess, "");
                    break;
                case "OpenFail":
                    coolSplashCallBack(CoolSplash.OpenFail, paramStrList[1]);
                    break;
                case "Show":
                    coolSplashCallBack(CoolSplash.Show, "");
                    break;
                case "0":
                    coolSplashCallBack(CoolSplash.Show, paramStrList[1]);
                    break;
                case "1":
                    coolSplashCallBack(CoolSplash.Error, paramStrList[1]);
                    break;
                case "2":
                    coolSplashCallBack(CoolSplash.Close, paramStrList[1]);
                    break;
            }
        }
        
#if DY_MINI_GAME || KS_MINI_GAME

        public void Start()
        {
#if DY_MINI_GAME
            if (Application.platform != RuntimePlatform.Android)
            {
                Wb.Extend.Log.Debug(Tag, "设置OnAppShow回调");
                StarkSDK.API.GetStarkAppLifeCycle().onAppShow += () =>
                {
                    //Wb.Extend.Log.Debug(Tag, "OnShow 切换到前台时执行");
                    OnAppShow();
                };
            }
#endif
        }

        // 游戏进入后台时执行该方法 pause为true 切换回前台时pause为false
        public void OnApplicationPause(bool pauseStatus)
        {
            if (Application.platform == RuntimePlatform.Android)
            {
                if (pauseStatus)
                {
                    //切换到后台时执行 OnHide
                }
                else
                { 
                    //切换到前台时执行，游戏启动时执行一次 OnShow
                    OnAppShow();
                }
            }
        }
        
        private void OnAppShow()
        {
            //获取广告刷新间隔时间
            var adInterval = Wb.Extend.WbPlayerPrefs.GetInt("ad_interval", 300);
            //切换到前台时执行，游戏启动时执行一次
            var ms = Wb.Extend.WbPlayerPrefs.GetString("Ad_Request_Time", "");
            //Wb.Extend.Log.Debug(Tag, "OnAppShow 切换到前台时执行，触发广告检测逻辑~ save: " + ms);
            if (!string.IsNullOrEmpty(ms))
            {
                var cur = Wb.ToolManager.Instance.GetCurrentTimeMs();
                //Wb.Extend.Log.Debug(Tag, "OnAppShow 切换到前台时执行，触发广告检测逻辑~ cur: " + cur);
                var old = long.TryParse(ms, out var result);
                if (!old) return;
                cur -= result;
                Wb.Extend.Log.Debug(Tag, "OnAppShow 切换到前台时执行，触发广告检测逻辑~ sub: " + cur);
                if (cur < adInterval * 1000) return;
                Wb.Extend.Log.Debug(Tag, "OnAppShow 切换到前台时执行，满足时间限制主动触发获取广告配置~");
                InitAd();
            }
        }
#endif
        
        public void InitAd()
        {
            mInterface.InitAd();
        }
    }
}


