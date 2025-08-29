import { FairyEditor } from "csharp";

/**
 * 模块信息
 */
export interface ModelInfo {
    modelName: string,
    classInfo: FairyEditor.PublishHandler.ClassInfo,
    uuid: string,
}

export interface ClassInfo {
    name: string,
    modelResIDs: Array<string>
    modelArr: Array<ModelInfo>,
    classInfo: FairyEditor.PublishHandler.ClassInfo,
}
/**
 * 缓存当前生成类型的名字
 */
let cacheGenClassName: {
    [className: string]: ClassInfo
} = {};

export function getClassCount(): number {
    return Object.keys(cacheGenClassName).length;
}

/**
 * 添加记录
 * @param name 
 */
export function addClassName(handler: FairyEditor.PublishHandler, classInfo: FairyEditor.PublishHandler.ClassInfo) {

    let classModelInfo = classInfo.className.split('@');
    let name: string = classModelInfo[0];
    let modelName: string = classModelInfo.length > 1 ? classModelInfo[1] : "none";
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

/**
 * 检查类型model导出变量信息是否符合规范
 * @returns 
 */
export function mergeModelInfo(): boolean {
    for (const className in cacheGenClassName) {
        let classInfo = cacheGenClassName[className];
        let lastHASHValue:Array<string>= null;
        for (const modelInfo of classInfo.modelArr) {

            // modelInfo.classInfo.members.Sort();
            let tmpHASHCode = [];
            modelInfo.classInfo.members.ForEach((obj: FairyEditor.PublishHandler.MemberInfo) => {
                if (!(obj.varName[0] == 'n' && !isNaN(parseInt(obj.varName.substring(1, obj.varName.length - 1)))))
                    tmpHASHCode.push(obj.varName);
            });
            tmpHASHCode.sort();

            if (lastHASHValue == null) {
                lastHASHValue = tmpHASHCode;
            }
            else{

                if(lastHASHValue.length != tmpHASHCode.length){
                    console.error(`【Error】子model变量存在差异化 数量不同 比较:${JSON.stringify(lastHASHValue)} <=> ${JSON.stringify(tmpHASHCode)}`);
                    return false;
                }

                for(let index = 0; index < lastHASHValue.length; index++){
                    if(lastHASHValue[index] != tmpHASHCode[index]){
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

/**
 * 遍历要到处类型
 * @param call 
 */
export function foreachClassInfo(call: (classInfo: ClassInfo) => void) {
    for (const className in cacheGenClassName) {
        let classInfo = cacheGenClassName[className];
        call(classInfo);
    }
}

/**
 * 清空记录
 * @param name 
 */
export function clearClassName() {
    cacheGenClassName = {};
}

/**
 * 是否存在class
 * @param name 
 */
export function isHaveClass(name: string): boolean {
    return cacheGenClassName.hasOwnProperty(name);
}