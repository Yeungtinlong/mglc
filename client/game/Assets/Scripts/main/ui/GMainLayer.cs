using System;
using System.Collections.Generic;
using System.IO;
using ShineEngine;
#if DY_MINI_GAME
using StarkSDKSpace;
#endif
using UnityEngine;
using UnityEngine.UI;

public class GMainLayer : MainLayer
{
    public Image progressBar;
    public Text resName;
    public GameObject loadLayer;
    public GameObject bar;
    public Button loginBtn;
    public Button loginBtn1;
    public Button loginBtn2;
    public Button serviceBtn;
    public GameObject servicePanel;
    public Image infoBg;
    public Button touchBg;
    public Button closeServiceBtn;
    public Text pidText;
    public Text version;
    [Header("隐私政策单选按钮")] public Toggle privacyPolicyToggle;
    [Header("隐私政策按钮")] public Button privacyPolicyBtn;
    [Header("用户协议按钮")] public Button userAgreementBtn;
    [Header("通用提示")] public Image tipsItem;
    [Header("通用提示文本")] public Text tipsItemText;
    [Header("进度显示")] public Text ratioLb;

    [Header("登录按钮图标")] //根据渠道区分
    public List<Sprite> LoginBtnSprites;

    public Image progressAni;

    public void Awake()
    {
        var loninBtnImage = loginBtn.GetComponent<Image>();
#if SHINE_CHANNEL_DNANDROID
        loninBtnImage.sprite = LoginBtnSprites[1];
#else
        loninBtnImage.sprite = LoginBtnSprites[0];
#endif
        loninBtnImage.SetNativeSize();
    }


    //通用提示tween
    private int _tipsItemTween;

    private void Update()
    {
        if (GameC.gameLogin?._config?.data != null)
        {
            pidText.text = GameC.gameLogin?._config?.data.upid.ToString();
        }
        else if (GameC.player?.getData()?.syncData?.nativeUser != null)
        {
            var str = GameC.player?.getData()?.syncData?.nativeUser?.unionID;
            if (!string.IsNullOrEmpty(str))
            {
                pidText.text = str.Substring(0, str.Length / 2);
            }
        }

        version.text = "v:" + LocalSetting.config.gameVersion;
    }

    protected override void onProgress(string url, int curCount, int maxCount)
    {
        base.onProgress(url, curCount, maxCount);
        loadLayer.SetActive(true);
        bar.SetActive(true);
        float ratio = curCount * 1.0f / maxCount;
        ratioLb.text = "资源更新中... (" + (ratio * 100).ToString("F2") + "%)";
        progressBar.fillAmount = ratio;
        progressAni.transform.position = new Vector3(750/ratio
            ,progressAni.transform.position.y);
    }

    /// <summary>
    /// 更新文本信息
    /// </summary>
    /// <param name="url"></param>
    /// <param name="curCount"></param>
    /// <param name="maxCount"></param>
    protected override void onInfo(string text)
    {
        base.onInfo(text);
        loadLayer.SetActive(true);
        bar.SetActive(false);
        resName.gameObject.SetActive(true);
        resName.text = text;
    }

    protected override void onShowLoading()
    {
        base.onShowLoading();
        loadLayer.SetActive(true);
        bar.SetActive(false);

        serviceBtn.onClick.AddListener((() =>
        {
            if (openTalk())
            {
                return;
            }

            servicePanel.SetActive(true);
            if (infoBg.sprite == null)
            {
                string curUrl = Path.Combine(LocalSetting.config.cdnURL, LocalSetting.config.serverAppId,
                    "other/serviceBg.png");
                AssetControl.loadNetAsset(curUrl, EnumAssetType.Texture, ((success, s, arg3) =>
                {
                    if (servicePanel == null)
                    {
                        return;
                    }

                    if (success)
                    {
                        Texture2D texture = (Texture2D) arg3; // 创建一个空的Texture2D对象
                        if (infoBg != null)
                        {
                            infoBg.sprite = Sprite.Create(texture, new Rect(0, 0, texture.width, texture.height),
                                new Vector2());
                        }
                    }
                    else
                    {
                        servicePanel.SetActive(false);
                    }
                }));
            }
        }));

        touchBg.onClick.AddListener((() => { servicePanel.SetActive(false); }));

        closeServiceBtn.onClick.AddListener((() => { servicePanel.SetActive(false); }));
    }

    private bool openTalk()
    {
#if DY_MINI_GAME
        StarkSDK.API.OpenCustomerServicePage(
            (flag) =>
            {
                if (flag)
                {
                    Debug.LogWarning("[打开客服页 - 成功]");
                }
                else
                {
                    Debug.LogWarning("[打开客服页 - 失败]");
                }
            });
        return true;
#endif
        return false;
    }

    /// <summary>
    /// 显示开始按钮和隐私协议
    /// </summary>
    /// <param name="btnText"></param>
    /// <param name="onClick"></param>
    /// <param name="privacyPolicyAction">隐私协议</param>
    /// <param name="userAgreementAction">用户协议</param>
    protected override void onShowLoginBtn(string btnText, Action<int> onClick, Action privacyPolicyAction,
        Action userAgreementAction)
    {
        base.onShowLoginBtn(btnText, onClick, privacyPolicyAction, userAgreementAction);
        resName.gameObject.SetActive(false);
        loginBtn.transform.parent.gameObject.SetActive(true);
#if SHINE_CHANNEL_DNIOS
        loginBtn1.gameObject.SetActive(true);
        loginBtn2.gameObject.SetActive(true);
        loginBtn.gameObject.SetActive(false);
#else
        loginBtn.gameObject.SetActive(true);
        loginBtn1.gameObject.SetActive(false);
        loginBtn2.gameObject.SetActive(false);
#endif

        loginBtn.name = btnText;
        loginBtn.onClick.AddListener((() =>
        {
            if (privacyPolicyAction != null && userAgreementAction != null && !privacyPolicyToggle.isOn)
            {
                showTipsItem("请点击同意后进入游戏");
                return;
            }

            onClick?.Invoke(1);
        }));

        loginBtn1.onClick.AddListener((() =>
        {
            if (privacyPolicyAction != null && userAgreementAction != null && !privacyPolicyToggle.isOn)
            {
                showTipsItem("请点击同意后进入游戏");
                return;
            }

            onClick?.Invoke(8);
        }));

        loginBtn2.onClick.AddListener((() =>
        {
            if (privacyPolicyAction != null && userAgreementAction != null && !privacyPolicyToggle.isOn)
            {
                showTipsItem("请点击同意后进入游戏");
                return;
            }

            onClick?.Invoke(1);
        }));

        if (privacyPolicyAction != null && userAgreementAction != null)
        {
            privacyPolicyToggle.gameObject.SetActive(true);
            privacyPolicyToggle.isOn = MainC.save.getBool("GMainLayer_privacyPolicyToggle");
            privacyPolicyToggle.onValueChanged.AddListener((state) =>
            {
                MainC.save.setBool("GMainLayer_privacyPolicyToggle", state);
                privacyPolicyToggle.isOn = state;
            });
            privacyPolicyBtn.onClick.AddListener((() => { privacyPolicyAction?.Invoke(); }));
            userAgreementBtn.onClick.AddListener((() => { userAgreementAction?.Invoke(); }));
        }
    }

    protected override void onHideLoginBtn()
    {
        base.onHideLoginBtn();
        loginBtn.transform.parent.gameObject.SetActive(false);
    }

    /// <summary>
    /// 通用提示
    /// </summary>
    /// <param name="msg"></param>
    public void showTipsItem(string msg)
    {
        tipsItem.gameObject.SetActive(true);
        tipsItemText.text = msg;
        if (_tipsItemTween > 0)
        {
            Tween.normal.kill(_tipsItemTween);
        }

        _tipsItemTween = Tween.normal.create(1, 0, 1000, (value) =>
        {
            tipsItemText.color = new Color(tipsItemText.color.r, tipsItemText.color.g, tipsItemText.color.b, value);
            tipsItem.color = new Color(tipsItem.color.r, tipsItem.color.g, tipsItem.color.b, value);
        }, () => { _tipsItemTween = 0; }, EaseType.InQuint);
    }
}