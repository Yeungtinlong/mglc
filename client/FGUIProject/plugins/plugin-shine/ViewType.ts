/**
 * view类型
 */
export enum EnumViewType {
    None = 0,
    Scene,
    Layer,
    UI,
    Board,
    Tips,
    Dynamic,    //动态变化层，所有非system和debug层的对象，都可设置为动态层，动态层UI遵循后添加永远在最上层规则
    Top,
    System,
    Debug
}

export function getModelType(modelName: string): EnumViewType {
    for (var keyName in EnumViewType) {
        if (EnumViewType.hasOwnProperty(keyName) && isNaN(parseInt(keyName))) {
            if (modelName.length > keyName.length && modelName.substring(0, keyName.length) == keyName) {
                let result = EnumViewType[keyName] as unknown;
                return result as EnumViewType;
            }
        }
    }
    return EnumViewType.None;
}