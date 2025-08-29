//FYI: https://github.com/Tencent/puerts/blob/master/doc/unity/manual.md
import { UnityEngine, FairyEditor, System } from 'csharp';

import { createCode, createFactoryCode } from './CreateCode';
import { clearClassName, addClassName, mergeModelInfo, ClassInfo, foreachClassInfo } from './CacheCurCLass';


function onPublish(handler: FairyEditor.PublishHandler) {
    handler.genCode = false;
    let startTime = Date.now();
    let splitChart = '/';
    if (UnityEngine.Application.platform == UnityEngine.RuntimePlatform.WindowsPlayer) {
        splitChart = "\\";
    }
    handler.exportPath = `${handler.project.basePath.replace("FGUIProject", "game")}${splitChart}Assets${splitChart}Source${splitChart}automatic_fgui`;
    handler.exportCodePath = `${handler.project.basePath.replace("FGUIProject", "game")}${splitChart}Assets${splitChart}Scripts${splitChart}game${splitChart}fgui`;
    if(!System.IO.Directory.Exists(handler.exportPath)){
        System.IO.Directory.CreateDirectory(handler.exportPath);
    }
    // console.log(`开始生成 ... ${handler.exportPath}`);

    // handler.exportCodePath
    let classes = handler.CollectClasses(true, true, null);

    //缓存数据
    clearClassName();
    let classesCount = classes.Count;
    for (let index = 0; index < classesCount; index++) {
        let classInfo = classes.get_Item(index);
        addClassName(handler, classInfo);
    }

    //校验model合并的合法性
    if (!mergeModelInfo()) {
        console.log("【Error】生成失败，子模块校验未通过");
        return;
    }



    // return;
    //获取生成代码类型
    createCode(handler);
    createFactoryCode(handler);

    console.log("资源处理中 ... 请稍等");
    let completeFunc = () => {
        fixRes(handler.fileName, handler.exportPath);
        console.log("资源导出完成！ 耗时：" + ((Date.now() - startTime) * 0.001).toFixed(3) + " 秒");
        handler.remove_onComplete(completeFunc);
    };
    handler.add_onComplete(completeFunc);
}

function onDestroy() {
}

/**
 * 资源位置修正
 * @param moduleName 
 * @param exportPath 
 */
function fixRes(moduleName: string, exportPath: string) {
    console.log("处理资源 -> " + moduleName); 
    let files = System.IO.Directory.GetFiles(exportPath);
    let atlas: Array<string> = [];
    let fguis: Array<string> = [];
    let sounds: Array<string> = [];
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
        if (UnityEngine.Application.platform == UnityEngine.RuntimePlatform.WindowsPlayer) {
            srcUIPath = `\\automatic_fgui\\`;
        }
        let atlasPath = `/automatic_fgui_texture/${moduleName}/`;
        if (UnityEngine.Application.platform == UnityEngine.RuntimePlatform.WindowsPlayer) {
            atlasPath = `\\automatic_fgui_texture\\${moduleName}\\`;
        }
        let targetPath = item.replace(srcUIPath, atlasPath);
        System.IO.Directory.CreateDirectory(System.IO.Path.GetDirectoryName(targetPath));
        System.IO.File.Delete(targetPath);
        System.IO.File.Move(item, targetPath);
    }

    for (const item of sounds) {

        let srcUIPath = `/automatic_fgui/`;
        if (UnityEngine.Application.platform == UnityEngine.RuntimePlatform.WindowsPlayer) {
            srcUIPath = `\\automatic_fgui\\`;
        }
        let soundPath = `/automatic_fgui_sound/`;
        if (UnityEngine.Application.platform == UnityEngine.RuntimePlatform.WindowsPlayer) {
            soundPath = `\\automatic_fgui_sound\\`;
        }

        let targetPath = item.replace(srcUIPath, soundPath);
        System.IO.Directory.CreateDirectory(System.IO.Path.GetDirectoryName(targetPath));
        System.IO.File.Delete(targetPath);
        System.IO.File.Move(item, targetPath);
    }
}

export { onPublish, onDestroy };