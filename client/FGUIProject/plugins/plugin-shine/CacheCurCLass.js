"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
exports.isHaveClass = exports.clearClassName = exports.foreachClassInfo = exports.mergeModelInfo = exports.addClassName = exports.getClassCount = void 0;
/**
 * 缓存当前生成类型的名字
 */
let cacheGenClassName = {};
function getClassCount() {
    return Object.keys(cacheGenClassName).length;
}
exports.getClassCount = getClassCount;
/**
 * 添加记录
 * @param name
 */
function addClassName(handler, classInfo) {
    let classModelInfo = classInfo.className.split('@');
    let name = classModelInfo[0];
    let modelName = classModelInfo.length > 1 ? classModelInfo[1] : "none";
    if (!cacheGenClassName[name]) {
        cacheGenClassName[name] = {
            classInfo: classInfo,
            name,
            modelArr: [],
            modelResIDs: []
        };
    }
    cacheGenClassName[name].modelArr.push({
        modelName: modelName,
        classInfo: classInfo,
        uuid: `ui://${handler.pkg.id}${classInfo.resId}`
    });
    // console.log("生成代码类型 : " + classModelInfo[0] + "  " + (classModelInfo.length > 1 ? classModelInfo[1] : "none"));
}
exports.addClassName = addClassName;
/**
 * 检查类型model导出变量信息是否符合规范
 * @returns
 */
function mergeModelInfo() {
    for (const className in cacheGenClassName) {
        let classInfo = cacheGenClassName[className];
        let lastHASHValue = null;
        for (const modelInfo of classInfo.modelArr) {
            // modelInfo.classInfo.members.Sort();
            let tmpHASHCode = [];
            modelInfo.classInfo.members.ForEach((obj) => {
                if (!(obj.varName[0] == 'n' && !isNaN(parseInt(obj.varName.substring(1, obj.varName.length - 1)))))
                    tmpHASHCode.push(obj.varName);
            });
            tmpHASHCode.sort();
            if (lastHASHValue == null) {
                lastHASHValue = tmpHASHCode;
            }
            else {
                if (lastHASHValue.length != tmpHASHCode.length) {
                    console.error(`【Error】子model变量存在差异化 数量不同 比较:${JSON.stringify(lastHASHValue)} <=> ${JSON.stringify(tmpHASHCode)}`);
                    return false;
                }
                for (let index = 0; index < lastHASHValue.length; index++) {
                    if (lastHASHValue[index] != tmpHASHCode[index]) {
                        console.error(`【Error】子model变量存在差异化 比较:${lastHASHValue[index]} <=> ${tmpHASHCode[index]}`);
                        return false;
                    }
                }
            }
            classInfo.modelResIDs.push(modelInfo.uuid);
        }
    }
    return true;
}
exports.mergeModelInfo = mergeModelInfo;
/**
 * 遍历要到处类型
 * @param call
 */
function foreachClassInfo(call) {
    for (const className in cacheGenClassName) {
        let classInfo = cacheGenClassName[className];
        call(classInfo);
    }
}
exports.foreachClassInfo = foreachClassInfo;
/**
 * 清空记录
 * @param name
 */
function clearClassName() {
    cacheGenClassName = {};
}
exports.clearClassName = clearClassName;
/**
 * 是否存在class
 * @param name
 */
function isHaveClass(name) {
    return cacheGenClassName.hasOwnProperty(name);
}
exports.isHaveClass = isHaveClass;
