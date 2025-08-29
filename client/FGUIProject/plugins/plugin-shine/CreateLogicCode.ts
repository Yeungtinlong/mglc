import { FairyEditor, System } from 'csharp';
import CodeWriter from './CodeWriter';
import { EnumViewType, getModelType } from './ViewType';

export interface AutoLogicChild {
    [varName: string]://[变量名]:类型
    {
        varName: string,
        subModuleName: string,
        className: string,
    }
}

/**
 * 获取自定义组件变量字典 
 * return {
 *  [变量名]:类型
 * }
 * @param classCnt 
 */
export function filterCustom(memberCnt: System.Collections.Generic.List$1<FairyEditor.PublishHandler.MemberInfo>): AutoLogicChild {
    let result: AutoLogicChild = {};
    for (let j: number = 0; j < memberCnt.Count; j++) {
        let memberInfo = memberCnt.get_Item(j);

        console.log(memberInfo.varName
            + " " + memberInfo.res?.type
            + " " + memberInfo.type
            + " " + memberInfo.res?.name
            + " " + memberInfo.res?.file
            + " " + memberInfo.res?.path);

        if (memberInfo.res?.name && (!memberInfo.type.startsWith("G") || memberInfo.type.startsWith("GComponent"))) {

            let subModuleName = "none";
            if (memberInfo.res?.name.split("@").length > 1) {
                subModuleName = memberInfo.res?.name.split("@")[1];
            }

            result[memberInfo.varName] = {
                varName: memberInfo.varName,
                className: memberInfo.res?.name.split("@")[0],
                subModuleName: subModuleName,
            };
            // console.log("过滤结果" + "=>" + result[memberInfo.varName] + "  " + memberInfo.res?.name);
        }
    }
    return result;
}

/**
 * 过滤掉itemlogic
 * return {
 *  [变量名]:类型
 * }
 * @param classCnt 
 */
export function filterItemLogicCustom(memberCnt: System.Collections.Generic.List$1<FairyEditor.PublishHandler.MemberInfo>): AutoLogicChild {
    let result: AutoLogicChild = {};
    for (let j: number = 0; j < memberCnt.Count; j++) {
        let memberInfo = memberCnt.get_Item(j);

        if (memberInfo.res?.name && (!memberInfo.type.startsWith("G") || memberInfo.type.startsWith("GComponent"))) {
            if (getModelType(memberInfo.res?.name) != EnumViewType.None) {
                let subModuleName = "none";
                if (memberInfo.res?.name.split("@").length > 1) {
                    subModuleName = memberInfo.res?.name.split("@")[1];
                }

                result[memberInfo.varName] = {
                    varName: memberInfo.varName,
                    className: memberInfo.res?.name.split("@")[0],
                    subModuleName: subModuleName,
                };
                // console.log("过滤结果" + "=>" + result[memberInfo.varName] + "  " + memberInfo.res?.name);
            }
        }
    }
    return result;
}

export function fixTypeName(resName: string): string {

    // if(){

    // }

    return resName;
}

/**
 * 生成 model 对应的 logic.autogenerate.c# 文件
 * @param writer 
 * @param modelName 
 * @param exportCodePath 
 */
export function createLogicCode(writer: CodeWriter, modelName: string, exportCodePath: string) {

    writer.writeln(`using ShineEngine;`);
    writer.writeln(`using ShineEngine;`);
    writer.writeln(`using FairyGUI;`);
    writer.writeln(`using FairyGUI.Utils;`);

    let binderName = modelName + 'Logic';
    writer.writeln();

    //定义数据
    writer.writeln(`public partial class ${modelName}Data : IShowData`);
    writer.startBlock();
    writer.writeln();
    writer.endBlock();

    writer.writeln('public partial class %s : %s', binderName, "BaseLogic");
    writer.startBlock();

    // writer.writeln('public override void onCreate()');
    // writer.startBlock();
    // writer.writeln(`Ctrl.log("[${modelName}] logic 构建完成 ...");`);
    // writer.endBlock();
    // writer.writeln('public override void onLoadStart()');
    // writer.startBlock();
    // writer.writeln(`Ctrl.log("[${modelName}] 开始加载 model ...");`);
    // writer.endBlock();
    // writer.writeln('public override void onLoadEnd()');
    // writer.startBlock();
    // writer.writeln(`Ctrl.log("[${modelName}] model 加载完成 ...");`);
    // writer.endBlock();
    writer.writeln('public override void onShow()');
    writer.startBlock();
    writer.writeln(`// Ctrl.log("[${modelName}] model 显示 ...");`);
    writer.endBlock();
    // writer.writeln('public override void onParseFromParent()');
    // writer.startBlock();
    // writer.writeln(`Ctrl.log("[${modelName}] model 从编辑器获取参数设置当前节点完成（包括自定义数据） ...");`);
    // writer.endBlock();
    // writer.writeln('public override void onEnterStart()');
    // writer.startBlock();
    // writer.writeln(`Ctrl.log("[${modelName}] model 开始入场动作 ...");`);
    // writer.endBlock();
    // writer.writeln('public override void onEnterEnd()');
    // writer.startBlock();
    // writer.writeln(`Ctrl.log("[${modelName}] model 完成入场动作 ...");`);
    // writer.endBlock();
    // writer.writeln('public override void onUpdate(int dt)');
    // writer.startBlock();
    // writer.writeln('//update ...');
    // writer.endBlock();
    // writer.writeln('public override void onExitStart()');
    // writer.startBlock();
    // writer.writeln(`Ctrl.log("[${modelName}] model 开始离场动作 ...");`);
    // writer.endBlock();
    // writer.writeln('public override void onExitEnd()');
    // writer.startBlock();
    // writer.writeln(`Ctrl.log("[${modelName}] model 完成离场动作 ...");`);
    // writer.endBlock();
    // writer.writeln('public override void onDispose()');
    // writer.startBlock();
    // writer.writeln(`Ctrl.log("[${modelName}] model 销毁完成 ...");`);
    // writer.endBlock();

    writer.endBlock();
    console.log(`生成 - 非自动 - 代码 -> ${binderName}`);
}

/**
 * 生成 model 对应的 logic.c# 文件
 * @param writer 
 * @param modelName 
 * @param exportCodePath 
 */
export function createLogicAutoCode(writer: CodeWriter, packageName: string, modelName: string, childs: AutoLogicChild) {

    let className = modelName + 'Logic';
    writer.writeln();

    writer.writeln('public partial class %sData : %s', modelName, "IShowData");
    writer.startBlock();
    //子节点变量生成
    writer.writeln(`// logic子节点`);
    for (const varName in childs) {
        writer.writeln(`public ${childs[varName].className}Data ${varName}Data;`);
    }
    writer.endBlock();
    writer.writeln();

    writer.writeln('public partial class %s : %s', className, "BaseLogic");
    writer.startBlock();
    writer.writeln();
    writer.writeln(`/** 模块类型从定义 */`);
    writer.writeln(`public ${modelName} model => (${modelName}) _model;`);

    writer.writeln(`/** 显示模块数据从定义 */`);
    writer.writeln(`public ${modelName}Data showData`);
    writer.startBlock();
    writer.writeln(`get => (${modelName}Data)_showData;`);
    writer.writeln(`set`);
    writer.startBlock();
    writer.writeln(`_showData = value;`);
    writer.writeln(`if (state == EnumUIState.idle || state is >= EnumUIState.loaded and < EnumUIState.idle && !config.isLateRefreshData)`);
    writer.startBlock();
    writer.writeln(`onRefreshData();`);
    writer.endBlock();
    writer.endBlock();
    writer.endBlock();

    writer.writeln();

    //子节点变量生成
    writer.writeln(`// logic子节点`);
    for (const varName in childs) {
        writer.writeln(`private ${childs[varName].className}Logic ${varName}Logic;`);
    }
    writer.writeln();

    writer.writeln(`/** 记录当前类型显示的所有弹窗serialid */`);
    writer.writeln(`private static IntIntMap serialIDDict = new IntIntMap();`);
    writer.writeln();

    writer.writeln(`/** 获取弹窗数量 */`);
    writer.writeln(`public static int getViewCount()`);
    writer.startBlock();
    writer.writeln(`return serialIDDict.length();`);
    writer.endBlock();
    writer.writeln();

    // 构造函数
    writer.writeln(`public ${className}(string subModelName = "none", string name = "${className}"):base(name,subModelName)`);
    writer.startBlock();
    writer.writeln(`bindChilds();`);
    writer.endBlock();
    writer.writeln();

    // 绑定函数
    writer.writeln(`private void bindChilds()`);
    writer.startBlock();
    //子节点变量生成
    for (const varName in childs) {
        writer.writeln(`bindChild(${varName}Logic = new ${childs[varName].className}Logic("${childs[varName].subModuleName}","${varName}"));`);
    }
    writer.endBlock();
    writer.writeln();

    writer.writeln(`/** 绑定模块名字函数 */`);
    writer.writeln(`public override string getModelName()`);
    writer.startBlock();
    writer.writeln(`return "${modelName}";`);
    writer.endBlock();
    writer.writeln();

    writer.writeln(`/** 获取UUID */`);
    writer.writeln(`public override string getModelUUID()`);
    writer.startBlock();
    writer.writeln(`return ${modelName}.KEYS.uuidDict[this.subModelName];`);
    writer.endBlock();
    writer.writeln();

    //类型声明
    writer.writeln(`/** 获取类型 */`);
    writer.writeln(`public override int getViewType()`);
    writer.startBlock();
    writer.writeln(`return ${getModelType(modelName)};`);
    writer.endBlock();
    writer.writeln();

    writer.writeln(`/** 资源所在包FGUI资源包名 */`);
    writer.writeln(`public override string getPackageName()`);
    writer.startBlock();
    writer.writeln(`return "${packageName}";`);
    writer.endBlock();
    writer.writeln();

    writer.writeln(`/** 静态方法 - 构建默认数据 */`);
    writer.writeln(`public static ${modelName}Data newData()`);
    writer.startBlock();
    writer.writeln(`${modelName}Data showData = new ${modelName}Data();`);
    //子节点变量生成
    for (const varName in childs) {
        writer.writeln(`showData.${varName}Data = new ${childs[varName].className}Data();`);
    }
    for (const varName in childs) {
        writer.writeln(`showData.__childDataDict["${varName}"] = showData.${varName}Data;`);
    }
    writer.writeln(`return showData;`);
    writer.endBlock();
    writer.writeln();

    writer.writeln(`/** 构建默认数据 */`);
    writer.writeln(`public override IShowData getData()`);
    writer.startBlock();
    writer.writeln(`return newData();`);
    writer.endBlock();
    writer.writeln();

    // 构建方法
    writer.writeln(`/** 显示界面调用接口 */`);
    writer.writeln(`public static int show(string modelName, ${modelName}Data showData = null, Action<bool> showOver = null)`);
    writer.startBlock();

    writer.writeln(`if (!${modelName}.KEYS.uuidDict.contains(modelName))`);
    writer.startBlock();
    writer.writeln(`Ctrl.errorLog("[${modelName}] 不存在 子模块 " + modelName);`);
    writer.writeln(`return -1;`);
    writer.endBlock();
        
    writer.writeln(`if(showData == null)`);
    writer.startBlock();
    writer.writeln(`showData = newData();`);
    writer.endBlock();

    writer.writeln(`int serialID = GameC.fgui.addView(new ${className}(modelName), showData, showOver);`);
    writer.writeln(`serialIDDict[serialID] = serialID;`);
    writer.writeln(`return serialID;`);
    writer.endBlock();
    writer.writeln();

    writer.writeln(`/** 显示界面调用接口 */`);
    writer.writeln(`public static int show(${modelName}Data showData = null, Action<bool> showOver = null)`);
    writer.startBlock();
    writer.writeln(`return show( ${modelName}.KEYS.none ,showData, showOver);`);
    writer.endBlock();
    writer.writeln();

    writer.writeln(`/** 带有加载完成的回调 */`);
    writer.writeln(`public static int show(Action<bool> showOver)`);
    writer.startBlock();
    writer.writeln(`return show( ${modelName}.KEYS.none ,null, showOver);`);
    writer.endBlock();
    writer.writeln();

    // 销毁方法
    writer.writeln(`/** 移除界面调用接口 -1表示移除所有当前类型ui */`);
    writer.writeln(`public static void dispose(int serialID = -1)`);
    writer.startBlock();
    writer.writeln(`if (serialID == -1)`);
    writer.startBlock();
    writer.writeln(`int[] arr = serialIDDict.getKeys();`);
    writer.writeln(`for (int index = 0; index < arr.Length; index++)`);
    writer.startBlock();
    writer.writeln(`GameC.fgui.removeView(arr[index]);`);
    writer.endBlock();
    writer.writeln(`serialIDDict.clear();`);
    writer.endBlock();
    writer.writeln(`else`);
    writer.startBlock();
    writer.writeln(`GameC.fgui.removeView(serialID);`);
    writer.writeln(`serialIDDict.remove(serialID);`);

    writer.endBlock();
    writer.endBlock();

    writer.endBlock(); //class
    console.log(`生成 - 自动 - 代码 -> ${className}`);
}