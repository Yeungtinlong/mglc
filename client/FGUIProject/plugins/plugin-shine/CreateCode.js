"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
exports.createFactoryCode = exports.createCode = void 0;
const csharp_1 = require("csharp");
const CacheCurCLass_1 = require("./CacheCurCLass");
const CodeWriter_1 = require("./CodeWriter");
const CreateItemModelCode_1 = require("./CreateItemModelCode");
const CreateModelCode_1 = require("./CreateModelCode");
const ViewType_1 = require("./ViewType");
/**
 * 生成model代码
 * @param classCnt
 */
function createCode(handler) {
    let exportCodePath = handler.exportCodePath + '/' + handler.ToFilename(handler.pkg.name);
    handler.SetupCodeFolder(exportCodePath + "/generate", "cs");
    CacheCurCLass_1.foreachClassInfo((classInfo) => {
        let viewType = ViewType_1.getModelType(classInfo.name);
        if (viewType == ViewType_1.EnumViewType.None) {
            CreateItemModelCode_1.createItemModelCode(handler, classInfo);
        }
        else {
            CreateModelCode_1.createModelCode(handler, classInfo);
        }
    });
}
exports.createCode = createCode;
/**
 * 生成 GFGUIControl.cs 中自动绑定代码
 * @param classCnt
 */
function createFactoryCode(handler) {
    let codePkgName = handler.ToFilename(handler.pkg.name);
    ;
    //加入绑定代码到 GFGUIControl 内
    let hfguiControlPath = csharp_1.System.IO.Path.Combine(handler.exportCodePath.replace("fgui", "control"), "GFGUIControl.cs");
    // console.log(`[GFGUIControl 地址] : ${hfguiControlPath}`);
    let isHave = csharp_1.System.IO.File.Exists(hfguiControlPath);
    if (isHave) {
        let hfguiArr = csharp_1.System.IO.File.ReadAllLines(hfguiControlPath);
        let isRecord = false;
        //工程方法数据
        let overDict = {};
        //非工程方法数据
        let srcArr = [];
        let startRecordIndex = -1;
        let endRecordIndex = -1;
        //解析已有数据
        let curCodePkgName = "";
        let isOffsetHead = hfguiArr.get_Item(0) == `/** This is an automatically generated class by FairyGUI. Please do not modify it. **/`;
        for (let index = 0; index < hfguiArr.Length; index++) {
            let item = hfguiArr.get_Item(index);
            if (item.indexOf(`// auto add start`) != -1) {
                isRecord = true;
                startRecordIndex = index;
                if (isOffsetHead)
                    startRecordIndex -= 2;
            }
            else if (item.indexOf(`// auto add end`) != -1) {
                isRecord = false;
                endRecordIndex = index;
                if (isOffsetHead)
                    endRecordIndex -= 2;
            }
            if (item.indexOf(`// auto add pkg`) != -1) {
                curCodePkgName = item.replace(`// auto add pkg`, "").trim();
            }
            else if (item.length == 0) {
                curCodePkgName = "";
            }
            else if (isRecord && curCodePkgName != "") {
                overDict[curCodePkgName] = overDict[curCodePkgName] || [];
                overDict[curCodePkgName].push(item);
                // console.log(`已有记录 : \n${item}`);
            }
            else if (!isOffsetHead || (isOffsetHead && index > 1)) {
                srcArr.push(item);
            }
        }
        //修正已有数据
        overDict[codePkgName] = [];
        let table = "\t\t";
        CacheCurCLass_1.foreachClassInfo((classInfo) => {
            overDict[codePkgName].push(table + `${classInfo.name}.KEYS.registFGUI();`);
        });
        if (startRecordIndex == -1 && endRecordIndex == -1) {
            console.error(`GFGUIControl.cs : ${hfguiControlPath} 不存在`);
        }
        else {
            let writer = new CodeWriter_1.default();
            writer.reset();
            for (let index = 0; index < srcArr.length; index++) {
                writer.writeln(srcArr[index]);
                if (index == startRecordIndex) {
                    writer.writeln("");
                    for (const pkgName in overDict) {
                        const elementArr = overDict[pkgName];
                        if (elementArr.length > 0) {
                            writer.writeln(table + `// auto add pkg ${pkgName}`);
                            for (const element of elementArr) {
                                writer.writeln(element);
                            }
                            writer.writeln("");
                        }
                    }
                }
            }
            writer.save(hfguiControlPath);
        }
        console.log(`生成 - 自动注册 - 渲染代码`);
    }
    else {
        console.error(`GFGUIControl.cs : ${hfguiControlPath} 不存在`);
    }
}
exports.createFactoryCode = createFactoryCode;
