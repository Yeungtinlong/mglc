"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
exports.onDestroy = exports.onPublish = void 0;
//FYI: https://github.com/Tencent/puerts/blob/master/doc/unity/manual.md
const csharp_1 = require("csharp");
const CreateCode_1 = require("./CreateCode");
const CacheCurCLass_1 = require("./CacheCurCLass");
function onPublish(handler) {
    handler.genCode = false;
    let startTime = Date.now();
    let splitChart = '/';
    if (csharp_1.UnityEngine.Application.platform == csharp_1.UnityEngine.RuntimePlatform.WindowsPlayer) {
        splitChart = "\\";
    }
    handler.exportPath = `${handler.project.basePath.replace("FGUIProject", "game")}${splitChart}Assets${splitChart}Source${splitChart}automatic_fgui`;
    handler.exportCodePath = `${handler.project.basePath.replace("FGUIProject", "game")}${splitChart}Assets${splitChart}Scripts${splitChart}game${splitChart}fgui`;
    if (!csharp_1.System.IO.Directory.Exists(handler.exportPath)) {
        csharp_1.System.IO.Directory.CreateDirectory(handler.exportPath);
    }
    // console.log(`开始生成 ... ${handler.exportPath}`);
    // handler.exportCodePath
    let classes = handler.CollectClasses(true, true, null);
    //缓存数据
    CacheCurCLass_1.clearClassName();
    let classesCount = classes.Count;
    for (let index = 0; index < classesCount; index++) {
        let classInfo = classes.get_Item(index);
        CacheCurCLass_1.addClassName(handler, classInfo);
    }
    //校验model合并的合法性
    if (!CacheCurCLass_1.mergeModelInfo()) {
        console.log("【Error】生成失败，子模块校验未通过");
        return;
    }
    // return;
    //获取生成代码类型
    CreateCode_1.createCode(handler);
    CreateCode_1.createFactoryCode(handler);
    console.log("资源处理中 ... 请稍等");
    let completeFunc = () => {
        fixRes(handler.fileName, handler.exportPath);
        console.log("资源导出完成！ 耗时：" + ((Date.now() - startTime) * 0.001).toFixed(3) + " 秒");
        handler.remove_onComplete(completeFunc);
    };
    handler.add_onComplete(completeFunc);
}
exports.onPublish = onPublish;
function onDestroy() {
}
exports.onDestroy = onDestroy;
/**
 * 资源位置修正
 * @param moduleName
 * @param exportPath
 */
function fixRes(moduleName, exportPath) {
    console.log("处理资源 -> " + moduleName);
    let files = csharp_1.System.IO.Directory.GetFiles(exportPath);
    let atlas = [];
    let fguis = [];
    let sounds = [];
    for (let index = 0; index < files.Length; index++) {
        let fullName = files.get_Item(index);
        if (fullName.indexOf(`${moduleName}_atlas`) != -1) {
            atlas.push(fullName);
        }
        else if (fullName.indexOf(`${moduleName}_fui`) != -1) {
            fguis.push(fullName);
        }
        else if (fullName.indexOf(`.mp3`) != -1) {
            sounds.push(fullName);
        }
    }
    for (const item of atlas) {
        let srcUIPath = `/automatic_fgui/`;
        if (csharp_1.UnityEngine.Application.platform == csharp_1.UnityEngine.RuntimePlatform.WindowsPlayer) {
            srcUIPath = `\\automatic_fgui\\`;
        }
        let atlasPath = `/automatic_fgui_texture/${moduleName}/`;
        if (csharp_1.UnityEngine.Application.platform == csharp_1.UnityEngine.RuntimePlatform.WindowsPlayer) {
            atlasPath = `\\automatic_fgui_texture\\${moduleName}\\`;
        }
        let targetPath = item.replace(srcUIPath, atlasPath);
        csharp_1.System.IO.Directory.CreateDirectory(csharp_1.System.IO.Path.GetDirectoryName(targetPath));
        csharp_1.System.IO.File.Delete(targetPath);
        csharp_1.System.IO.File.Move(item, targetPath);
    }
    for (const item of sounds) {
        let srcUIPath = `/automatic_fgui/`;
        if (csharp_1.UnityEngine.Application.platform == csharp_1.UnityEngine.RuntimePlatform.WindowsPlayer) {
            srcUIPath = `\\automatic_fgui\\`;
        }
        let soundPath = `/automatic_fgui_sound/`;
        if (csharp_1.UnityEngine.Application.platform == csharp_1.UnityEngine.RuntimePlatform.WindowsPlayer) {
            soundPath = `\\automatic_fgui_sound\\`;
        }
        let targetPath = item.replace(srcUIPath, soundPath);
        csharp_1.System.IO.Directory.CreateDirectory(csharp_1.System.IO.Path.GetDirectoryName(targetPath));
        csharp_1.System.IO.File.Delete(targetPath);
        csharp_1.System.IO.File.Move(item, targetPath);
    }
}
