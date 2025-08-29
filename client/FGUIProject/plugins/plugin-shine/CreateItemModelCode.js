"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
exports.createItemModelCode = void 0;
const csharp_1 = require("csharp");
const CodeWriter_1 = require("./CodeWriter");
const CreateItemLogicCode_1 = require("./CreateItemLogicCode");
const CreateModelCode_1 = require("./CreateModelCode");
const EditorUtils_1 = require("./EditorUtils");
/**
 * 生成 item model代码
 * @param classCnt
 */
function createItemModelCode(handler, classInfo) {
    let exportCodePath = handler.exportCodePath + '/' + handler.ToFilename(handler.pkg.name);
    let writer = new CodeWriter_1.default();
    let members = classInfo.classInfo.members;
    writer.reset();
    writer.writeln('using System;');
    writer.writeln('using FairyGUI;');
    writer.writeln('using FairyGUI.Utils;');
    writer.writeln('using UnityEngine;');
    writer.writeln('using ShineEngine;');
    writer.writeln();
    writer.writeln('public class %s : %s', classInfo.name, CreateModelCode_1.getSuperClassName(classInfo.classInfo));
    writer.startBlock();
    writer.writeln();
    {
        //生成key
        writer.writeln(`public class KEYS`);
        writer.startBlock();
        let mapInfo = [];
        writer.writeln(`public const string none = "none";`);
        for (const modelInfo of classInfo.modelArr) {
            if (modelInfo.modelName != "none") {
                writer.writeln(`public const string ${modelInfo.modelName} = "${modelInfo.modelName}";`);
            }
            mapInfo.push(`{ "${modelInfo.modelName}", "${modelInfo.uuid}" }`);
        }
        writer.writeln(`public static SMap < string, string > uuidDict = new SMap<string, string>(${mapInfo.length})`);
        writer.writeln("{");
        for (let index = 0; index < mapInfo.length; index++) {
            if (index == mapInfo.length - 1) {
                writer.writeln(`    ${mapInfo[index]}`);
            }
            else {
                writer.writeln(`    ${mapInfo[index]},`);
            }
        }
        writer.writeln("};");
        writer.writeln(`public static void registFGUI()`);
        writer.startBlock();
        for (const modelInfo of classInfo.modelArr) {
            writer.writeln(`UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.${modelInfo.modelName}], () => new ${classInfo.name}(KEYS.${modelInfo.modelName}));`);
        }
        writer.endBlock();
        writer.endBlock();
        writer.writeln(`public static string URL(string subModelName = KEYS.none)`);
        writer.startBlock();
        writer.writeln(`return KEYS.uuidDict[subModelName];`);
        writer.endBlock();
    }
    writer.writeln('public %sLogic logic => (%sLogic) _logic;', classInfo.name, classInfo.name);
    writer.writeln();
    let memberCnt = members.Count;
    for (let j = 0; j < memberCnt; j++) {
        let memberInfo = members.get_Item(j);
        let typeDef = EditorUtils_1.EditorUtils.getUserType(handler, memberInfo);
        typeDef = CreateModelCode_1.fixExCommentType(typeDef);
        writer.writeln('public %s %s;', typeDef, memberInfo.varName);
    }
    // writer.writeln('public const string URL = "ui://%s%s";', handler.pkg.id, classInfo.classInfo.resId);
    writer.writeln();
    //item 生成logic对象
    writer.writeln(`public ${classInfo.name}(string subName) : base(subName)`);
    writer.startBlock();
    writer.writeln(`_logic = new ${classInfo.name}Logic(subName);`);
    writer.writeln(`_logic.bindModel(this);`);
    writer.writeln(`GameC.fgui.addItemLogic((ItemLogic)_logic);`);
    writer.endBlock();
    writer.writeln();
    writer.writeln(`public override void Dispose()`);
    writer.startBlock();
    writer.writeln(`GameC.fgui.removeItemLogic(logic);`);
    writer.writeln(`logic.dispose();`);
    writer.writeln(`base.Dispose();`);
    writer.endBlock();
    writer.writeln();
    writer.writeln('public override void ConstructFromXML(FairyGUI.Utils.XML xml)');
    writer.startBlock();
    writer.writeln('base.ConstructFromXML(xml);');
    writer.writeln();
    writer.writeln('try');
    writer.startBlock();
    //处理不同的类型
    for (let index = 0; index < classInfo.modelArr.length; index++) {
        let tmpModel = classInfo.modelArr[index];
        if (index == 0) {
            writer.writeln(`if (subName == KEYS.${tmpModel.modelName})`);
        }
        else {
            writer.writeln(`else if (subName == KEYS.${tmpModel.modelName})`);
        }
        writer.startBlock();
        for (let j = 0; j < memberCnt; j++) {
            let memberInfo = tmpModel.classInfo.members.get_Item(j);
            let typeDef = EditorUtils_1.EditorUtils.getUserType(handler, memberInfo);
            typeDef = CreateModelCode_1.fixExCommentType(typeDef);
            if (memberInfo.group == 0) {
                writer.writeln('%s = (%s)GetChildAt(%s);', memberInfo.varName, typeDef, memberInfo.index);
            }
            else if (memberInfo.group == 1) {
                writer.writeln('%s = GetControllerAt(%s);', memberInfo.varName, memberInfo.index);
            }
            else {
                writer.writeln('%s = GetTransitionAt(%s);', memberInfo.varName, memberInfo.index);
            }
        }
        writer.endBlock();
    }
    writer.endBlock();
    writer.writeln('catch (Exception e)');
    writer.startBlock();
    writer.writeln(`Ctrl.errorLog("[解析FGUI错误] 尝试重新导出fgui到unity项目");`);
    writer.endBlock();
    writer.writeln('logic.name = this.name;');
    writer.writeln('_logic.show();');
    writer.endBlock();
    writer.writeln();
    /** 创建对象 */
    writer.writeln(`/** 创建对象 */`);
    writer.writeln(`public static ${classInfo.name} create(string subModelName = ${classInfo.name}.KEYS.none)`);
    writer.startBlock();
    writer.writeln(`string uuid = ${classInfo.name}.URL(subModelName);`);
    writer.writeln(`if (string.IsNullOrEmpty(uuid))`);
    writer.startBlock();
    writer.writeln(`Ctrl.errorLog("[${classInfo.name}.create] 找不到 指定 model ：" + subModelName);`);
    writer.writeln(`return null;`);
    writer.endBlock();
    writer.writeln(`return UIPackage.CreateObjectFromURL(uuid) as ${classInfo.name};`);
    writer.endBlock();
    writer.writeln();
    writer.endBlock(); //class
    // writer.save(exportCodePath + '/generate/' + classInfo.name + '.cs');
    console.log(`生成 - item - 渲染 - 代码 -> ${classInfo.classInfo.className}`);
    CreateItemLogicCode_1.createItemLogicAutoCode(writer, handler.ToFilename(handler.pkg.name), classInfo.name);
    writer.save(exportCodePath + '/generate/' + classInfo.name + '.autogenerate' + '.cs');
    let logicExportPath = exportCodePath + '/' + classInfo.name + 'Logic.cs';
    let isHave = csharp_1.System.IO.File.Exists(logicExportPath);
    if (!isHave) {
        writer.reset();
        CreateItemLogicCode_1.createItemLogicCode(writer, classInfo.name, exportCodePath);
        writer.save(logicExportPath);
    }
}
exports.createItemModelCode = createItemModelCode;
