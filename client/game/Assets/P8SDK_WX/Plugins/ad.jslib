mergeInto(LibraryManager.library, {
    WXAdInit: function (data, callbackId) {
        let jsObj = JSON.parse(UTF8ToString(data));
        callbackId = UTF8ToString(callbackId);
        GameGlobal.P8SDK.wxADinit(jsObj.rewardedVideoAdOption, jsObj.interstitialAdOption, jsObj.bannerAdOption, jsObj.customAdOption)
            .then(res => {
                GameGlobal.P8Utils.SendCallback("WXAdInitCallback", (callbackId), "success", res);
            })
            .catch(err => {
                GameGlobal.P8Utils.SendCallback("WXAdInitCallback", (callbackId), "fail", err);
            });
    },

    VideoAdShow: function (data, callbackId) {
        let jsObj = JSON.parse(UTF8ToString(data));
        callbackId = UTF8ToString(callbackId);
        let success = function () {
            GameGlobal.P8Utils.SendCallback("VideoAdShowCallback", (callbackId), "success");
        };
        let close = function () {
            GameGlobal.P8Utils.SendCallback("VideoAdShowCallback", (callbackId), "close");
        };
        let fail = function (err) {
            GameGlobal.P8Utils.SendCallback("VideoAdShowCallback", (callbackId), "fail", err);
        };

        GameGlobal.P8SDK.videoADShow(success, close, fail, jsObj.adPosition);
    },

    SceneAdShow: function (data, callbackId) {
        let jsObj = JSON.parse(UTF8ToString(data));
        callbackId = UTF8ToString(callbackId);
        let close = function () {
            GameGlobal.P8Utils.SendCallback("SceneAdShowCallback", (callbackId), "close");
        };
        let fail = function () {
            GameGlobal.P8Utils.SendCallback("SceneAdShowCallback", (callbackId), "fail");
        };

        GameGlobal.P8SDK.sceneADShow(close, fail, jsObj.adPosition);
    },

    BannerAdShow: function (data) {
        let jsObj = JSON.parse(UTF8ToString(data));
        GameGlobal.P8SDK.bannerAdShow(jsObj.adPosition);
    },

    BannerAdHide: function () {
        GameGlobal.P8SDK.bannerAdHide();
    },

    CustomAdShow: function (data) {
        let jsObj = JSON.parse(UTF8ToString(data));
        GameGlobal.P8SDK.customADShow(jsObj.adPosition);
    },

    CustomAdHide: function () {
        GameGlobal.P8SDK.customADHide();
    },

    CustomAdOnClose: function (callbackId) {
        callbackId = UTF8ToString(callbackId);
        let complete = function () {
            GameGlobal.P8Utils.SendCallback("CustomAdOnCloseCallback", callbackId, "complete");
        };

        GameGlobal.P8SDK.customADOnclose(complete);
    },
});