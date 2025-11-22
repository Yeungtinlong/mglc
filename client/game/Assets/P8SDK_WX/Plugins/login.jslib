mergeInto(LibraryManager.library, {
    Login: function (callbackId) {
        callbackId = UTF8ToString(callbackId);
        let success = function (data) {
            GameGlobal.P8Utils.SendCallback("LoginCallback", callbackId, "success", data);
        };
        let fail = function (data) {
            GameGlobal.P8Utils.SendCallback("LoginCallback", callbackId, "fail", data);
        };

        GameGlobal.P8SDK.login().then((data) => {
            console.log(data);
            if (data.result == 0) {
                success(data);
            } else {
                fail(data);
            }
        });
    },
});