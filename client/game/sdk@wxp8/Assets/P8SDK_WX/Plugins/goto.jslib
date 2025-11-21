mergeInto(LibraryManager.library, {
    GotoMiniProgram: function (data, callbackId) {
        callbackId = UTF8ToString(callbackId);
        let jsObj = JSON.parse(UTF8ToString(data));

        let success = function (res) {
            GameGlobal.P8Utils.SendCallback("GotoMiniProgramCallback", callbackId, "success", res);
        };

        let fail = function (res) {
            GameGlobal.P8Utils.SendCallback("GotoMiniProgramCallback", callbackId, "fail", res);
        };

        GameGlobal.P8SDK.gotoMiniProgram(jsObj).then((data) => {
            if (data.result == 0) {
                success(data);
            } else {
                fail(data);
            }
        });
    }
});