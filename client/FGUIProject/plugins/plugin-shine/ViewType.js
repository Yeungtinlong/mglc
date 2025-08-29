"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
exports.getModelType = exports.EnumViewType = void 0;
/**
 * view类型
 */
var EnumViewType;
(function (EnumViewType) {
    EnumViewType[EnumViewType["None"] = 0] = "None";
    EnumViewType[EnumViewType["Scene"] = 1] = "Scene";
    EnumViewType[EnumViewType["Layer"] = 2] = "Layer";
    EnumViewType[EnumViewType["UI"] = 3] = "UI";
    EnumViewType[EnumViewType["Board"] = 4] = "Board";
    EnumViewType[EnumViewType["Tips"] = 5] = "Tips";
    EnumViewType[EnumViewType["Dynamic"] = 6] = "Dynamic";
    EnumViewType[EnumViewType["Top"] = 7] = "Top";
    EnumViewType[EnumViewType["System"] = 8] = "System";
    EnumViewType[EnumViewType["Debug"] = 9] = "Debug";
})(EnumViewType = exports.EnumViewType || (exports.EnumViewType = {}));
function getModelType(modelName) {
    for (var keyName in EnumViewType) {
        if (EnumViewType.hasOwnProperty(keyName) && isNaN(parseInt(keyName))) {
            if (modelName.length > keyName.length && modelName.substring(0, keyName.length) == keyName) {
                let result = EnumViewType[keyName];
                return result;
            }
        }
    }
    return EnumViewType.None;
}
exports.getModelType = getModelType;
