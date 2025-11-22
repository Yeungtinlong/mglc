mergeInto(LibraryManager.library, {

    OnActiveFunc: function (callbackId) {
        callbackId = UTF8ToString(callbackId);
        let success = function (res) {
            GameGlobal.P8Utils.SendCallback("OnActiveFuncCallback", callbackId, "success", res);
        };
        let fail = function (res) {
            GameGlobal.P8Utils.SendCallback("OnActiveFuncCallback", callbackId, "fail", res);
        };
        GameGlobal.P8LogSDK.onActiveFunc().then((data) => {
            if (data.result == 0) {
                success(data);
            } else {
                fail(data);
            }
        });
    },

    PushLoginData: function (loginData, callbackId) {
        callbackId = UTF8ToString(callbackId);
        let jsObj = JSON.parse(UTF8ToString(loginData));
        let success = function (res) {
            GameGlobal.P8Utils.SendCallback("PushLoginDataCallback", callbackId, "success", res);
        };
        let fail = function (res) {
            GameGlobal.P8Utils.SendCallback("PushLoginDataCallback", callbackId, "fail", res);
        };

        GameGlobal.P8LogSDK.pushLoginData(jsObj).then((data) => {
            console.log(data);
            if (data.result == 0) {
                success(data);
            } else {
                fail(data);
            }
        });
    },

    UpgradeRecord: function (gradeData, callbackId) {
        callbackId = UTF8ToString(callbackId);
        let jsObj = JSON.parse(UTF8ToString(gradeData));
        let success = function (res) {
            GameGlobal.P8Utils.SendCallback("UpgradeRecordCallback", callbackId, "success", res);
        };
        let fail = function (res) {
            GameGlobal.P8Utils.SendCallback("UpgradeRecordCallback", callbackId, "fail", res);
        };

        GameGlobal.P8LogSDK.upGradeRecord(jsObj).then((data) => {
            console.log(data);
            if (data.result == 0) {
                success(data);
            } else {
                fail(data);
            }
        });
    },

    SignLog: function (login_order, callbackId) {
        callbackId = UTF8ToString(callbackId);
        let jsObj = JSON.parse(UTF8ToString(login_order));
        let success = function (res) {
            GameGlobal.P8Utils.SendCallback("SignLogCallback", callbackId, "success", res);
        };
        let fail = function (res) {
            GameGlobal.P8Utils.SendCallback("SignLogCallback", callbackId, "fail", res);
        };

        GameGlobal.P8LogSDK.signLog(jsObj).then((data) => {
            if (data.result == 0) {
                success(data);
            } else {
                fail(data);
            }
        });
    },

    LevelUpgrade: function (arg) {
        let jsObj = JSON.parse(UTF8ToString(arg));
        GameGlobal.P8LogSDK.levelUpGrade(jsObj);
    },

    WxVideoAutoLog: function (arg, callbackId) {
        callbackId = UTF8ToString(callbackId);
        let jsObj = JSON.parse(UTF8ToString(arg));
        let success = function (res) {
            GameGlobal.P8Utils.SendCallback("WxVideoAutoLogCallback", callbackId, "success", res);
        };
        let fail = function (err) {
            GameGlobal.P8Utils.SendCallback("WxVideoAutoLogCallback", callbackId, "fail", err);
        };
        GameGlobal.P8LogSDK.wxVideoAutoLog(jsObj).then((data) => {
            if (data.result == 0) {
                success(data);
            } else {
                fail(data);
            }
        });
    },
});