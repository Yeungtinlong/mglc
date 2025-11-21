var P8Utils = {};

P8Utils.SendCallback = function (methodName, callbackId, type, res = null) {
    GameGlobal.Module.SendMessage("P8SDKManagerHandler", methodName, JSON.stringify({
        callbackId: callbackId,
        type: type,
        res: res ? JSON.stringify(res) : null,
    }));
};

GameGlobal.P8Utils = P8Utils;