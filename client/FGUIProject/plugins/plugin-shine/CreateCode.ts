import { FairyEditor, System } from 'csharp';
import { ClassInfo, foreachClassInfo, getClassCount } from './CacheCurCLass';
import CodeWriter from './CodeWriter';
import { createItemModelCode } from './CreateItemModelCode';
import { createModelCode } from './CreateModelCode';
import { getModelType, EnumViewType } from './ViewType';



/**
 * 生成model代码
 * @param classCnt 
 */
export function createCode(handler: FairyEditor.PublishHandler) {
    let exportCodePath = handler.exportCodePath + '/' + handler.ToFilename(handler.pkg.name);

    handler.SetupCodeFolder(exportCodePath + "/generate", "cs");
    foreachClassInfo((classInfo: ClassInfo) => {
        let viewType = getModelType(classInfo.name);
        if (viewType == EnumViewType.None) {
            createItemModelCode(handler, classInfo);
        }
        else {
            createModelCode(handler, classInfo);
        }
    });
}


/**
 * 生成 GFGUIControl.cs 中自动绑定代码
 * @param classCnt 
 */
export function createFactoryCode(handler: FairyEditor.PublishHandler) {
    let codePkgName = handler.ToFilename(handler.pkg.name);;
    //加入绑定代码到 GFGUIControl 内
    let hfguiControlPath = System.IO.Path.Combine(handler.exportCodePath.replace("fgui", "control"), "GFGUIControl.cs");
    // console.log(`[GFGUIControl 地址] : ${hfguiControlPath}`);
    let isHave = System.IO.File.Exists(hfguiControlPath);
    if (isHave) {
        let hfguiArr: System.Array$1<string> = System.IO.File.ReadAllLines(hfguiControlPath);
        let isRecord = false;

        //工程方法数据
        let overDict: { [codePkgName: string]: Array<string> } = {};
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
        let table: string = "\t\t";
        foreachClassInfo((classInfo: ClassInfo) => {
            overDict[codePkgName].push(table + `${classInfo.name}.KEYS.registFGUI();`);
        });

        if (startRecordIndex == -1 && endRecordIndex == -1) {
            console.error(`GFGUIControl.cs : ${hfguiControlPath} 不存在`);
        }
        else {
            let writer = new CodeWriter();
            writer.reset();
            for (let index = 0; index < srcArr.length; index++) {
                writer.writeln(srcArr[index]);
                if (index == startRecordIndex) {
                    writer.writeln("");
                    for (const pkgName in overDict) {
                        const elementArr: Array<string> = overDict[pkgName];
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