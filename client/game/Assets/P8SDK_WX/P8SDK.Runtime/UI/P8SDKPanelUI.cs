using ShineEngine.LitJson;
using UnityEngine;
using UnityEngine.UI;

namespace P8SDKWeChat.UI
{
    public class P8SDKPanelUI : MonoBehaviour
    {
        [SerializeField] private Button _loginButton;

        [SerializeField] private Button _onActiveFuncButton;
        [SerializeField] private Button _pushLoginDataButton;
        [SerializeField] private Button _upgradeRecordButton;
        [SerializeField] private Button _signLogButton;
        [SerializeField] private Button _levelUpgradeButton;
        [SerializeField] private Button _wxVideoAutoLogButton;

        [SerializeField] private Button _wxAdInitButton;
        [SerializeField] private Button _videoAdShowButton;
        [SerializeField] private Button _sceneAdShowButton;
        [SerializeField] private Button _bannerAdShowButton;
        [SerializeField] private Button _bannerAdHideButton;
        [SerializeField] private Button _customAdShowButton;
        [SerializeField] private Button _customAdHideButton;
        [SerializeField] private Button _customAdOnCloseButton;

        [SerializeField] private Button _gotoMiniProgramButton;

        public void Awake()
        {
            _loginButton.onClick.AddListener(LoginButton_OnClick);

            _onActiveFuncButton.onClick.AddListener(OnActiveFuncButton_OnClick);
            _pushLoginDataButton.onClick.AddListener(PushLoginDataButton_OnClick);
            _upgradeRecordButton.onClick.AddListener(UpgradeRecordButton_OnClick);
            _signLogButton.onClick.AddListener(SignLogButton_OnClick);
            _levelUpgradeButton.onClick.AddListener(LevelUpgradeButton_OnClick);
            _wxVideoAutoLogButton.onClick.AddListener(WxVideoAutoLogButton_OnClick);

            _wxAdInitButton.onClick.AddListener(WXAdInitButton_OnClick);
            _videoAdShowButton.onClick.AddListener(VideoAdShowButton_OnClick);
            _sceneAdShowButton.onClick.AddListener(SceneAdShowButton_OnClick);
            _bannerAdHideButton.onClick.AddListener(BannerAdHideButton_OnClick);
            _bannerAdShowButton.onClick.AddListener(BannerAdShowButton_OnClick);
            _customAdShowButton.onClick.AddListener(CustomAdShowButton_OnClick);
            _customAdHideButton.onClick.AddListener(CustomAdHideButton_OnClick);
            _customAdOnCloseButton.onClick.AddListener(CustomAdOnCloseButton_OnClick);

            _gotoMiniProgramButton.onClick.AddListener(GotoMiniProgramButton_OnClick);
        }

        private void LoginButton_OnClick()
        {
            P8SDK.Login(new LoginOption()
            {
                success = res => Debug.Log($"login success: {JsonMapper.ToJson(res)}"),
                fail = res => Debug.Log($"login fail: {JsonMapper.ToJson(res)}"),
            });
        }

        private void OnActiveFuncButton_OnClick()
        {
            P8SDK.OnActiveFunc(new GeneralCallbackOption()
            {
                success = res => P8SDK.Log($"OnActiveFunc success: {JsonMapper.ToJson(res)}"),
                fail = res => P8SDK.Log($"OnActiveFunc fail: {JsonMapper.ToJson(res)}"),
            });
        }

        private void PushLoginDataButton_OnClick()
        {
            P8SDK.PushLoginData(new PushLoginDataOption()
            {
                loginData = new PushLoginDataOption.LoginData()
                {
                    sid = "test_sid",
                    level = "10",
                    oaid = "test_oaid",
                    onlinetime = "9999",
                    roleid = "test_roleid",
                    rolename = "test_rolename",
                    username = "test_username",
                    vip = "9999",
                },
                success = res => Debug.Log($"PushLoginData success: {JsonMapper.ToJson(res)}"),
                fail = res => Debug.Log($"PushLoginData fail: {JsonMapper.ToJson(res)}"),
            });
        }

        private void UpgradeRecordButton_OnClick()
        {
            P8SDK.UpgradeRecord(new UpgradeRecordOption()
            {
                gradeData = new UpgradeRecordOption.GradeData()
                {
                    level = "1",
                    oaid = "test_oaid",
                    onlinetime = "9999",
                    roleid = "test_roleid",
                    rolename = "test_rolename",
                    sid = "test_sid",
                    vip = "9999",
                },
                success = res => Debug.Log($"UpgradeRecord success: {JsonMapper.ToJson(res)}"),
                fail = res => Debug.Log($"UpgradeRecord fail: {JsonMapper.ToJson(res)}"),
            });
        }

        private void SignLogButton_OnClick()
        {
            P8SDK.SignLog(new SignLogOption()
            {
                loginOrder = new SignLogOption.LoginOrder()
                {
                    level = "9999",
                    roleid = "test_roleid",
                    rolename = "test_rolename",
                    sid = "test_sid",
                },
                success = res => Debug.Log($"SignLog success. {JsonMapper.ToJson(res)}"),
                fail = res => Debug.Log($"SignLog fail: {JsonMapper.ToJson(res)}"),
            });
        }

        private void LevelUpgradeButton_OnClick()
        {
            P8SDK.LevelUpgrade(new LevelUpgradeOption()
            {
                level = "9999",
                level_status = "1",
            });
        }

        private void WxVideoAutoLogButton_OnClick()
        {
            P8SDK.WxVideoAutoLog(new WxVideoAutoLogOption()
            {
                data = new WxVideoAutoLogOption.Data()
                {
                    sid = "test_sid",
                    roleid = "test_roleid",
                    rolename = "test_rolename",
                    level = "test_level",
                    ad_slot = "test_ad_slot",
                    ad_unit_ad = "test_ad_unit_ad",
                    type = "test_type",
                    status = "test_status",
                    ad_position = "test_ad_position",
                },
                success = () => P8SDK.Log("WxVideoAutoLog success"),
                fail = (res) => P8SDK.Log($"WxVideoAutoLog fail {res.data.msg}"),
            });
        }

        private void WXAdInitButton_OnClick()
        {
            P8SDK.WXAdInit(new WXAdInitOption()
            {
                rewardedVideoAdOption = new RewardedVideoAdOption()
                {
                    adUnitId = "adunit-646d6e72bf2e9d2f",
                    loadAdSuccessCallback = () => P8SDK.Log("Load ad success"),
                    loadAdFailCallback = (res) => P8SDK.Log($"Load ad fail {res.data.msg}"),
                },
            });
        }

        private void VideoAdShowButton_OnClick()
        {
            P8SDK.VideoAdShow(new VideoAdShowOption()
            {
                success = () => Debug.Log($"VideoAdShow success."),
                close = () => Debug.Log($"VideoAdShow close."),
                fail = res => Debug.Log($"VideoAdShow fail: {res.err}"),
                data = new VideoAdShowOption.Data() { adPosition = "video_test_ad_position" },
            });
        }

        private void SceneAdShowButton_OnClick()
        {
            P8SDK.SceneAdShow(new SceneAdShowOption()
            {
                close = () => Debug.Log($"SceneAdShow close."),
                fail = () => Debug.Log($"SceneAdShow fail."),
                data = new SceneAdShowOption.Data() { adPosition = "scene_test_ad_position" },
            });
        }

        private void BannerAdShowButton_OnClick()
        {
            P8SDK.BannerAdShow(new BannerAdShowOption()
            {
                adPosition = "banner_test_ad_position",
            });
        }

        private void BannerAdHideButton_OnClick()
        {
            P8SDK.BannerAdHide();
        }

        private void CustomAdShowButton_OnClick()
        {
            P8SDK.CustomAdShow(new CustomAdShowOption()
            {
                adPosition = "custom_test_ad_position",
            });
        }

        private void CustomAdHideButton_OnClick()
        {
            P8SDK.CustomAdHide();
        }

        private void CustomAdOnCloseButton_OnClick()
        {
            P8SDK.CustomAdOnClose(new GeneralCompleteCallbackOption()
            {
                complete = () => Debug.Log($"CustomAdOnClose complete."),
            });
        }

        private void GotoMiniProgramButton_OnClick()
        {
            P8SDK.GotoMiniProgram(new GotoMiniProgramOption()
            {
                data = new GotoMiniProgramOption.GotoMiniProgramData()
                {
                    appId = "wx2c0f17fd75e8b1f2",
                },
                success = res => P8SDK.Log($"GotoMiniProgram success."),
                fail = res => P8SDK.Log($"GotoMiniProgram fail."),
            });
        }
    }
}