import { FairyEditor, System } from 'csharp';
import CodeWriter from './CodeWriter';

export interface AutoLogicChild {
    //[变量名]:类型
    [key: string]: string
}

/**
 * 生成 model 对应的 logic.autogenerate.c# 文件
 * @param writer 
 * @param modelName 
 * @param exportCodePath 
 */
export function createItemLogicCode(writer: CodeWriter, modelName: string, exportCodePath: string) {

    writer.writeln(`using ShineEngine;`);
    writer.writeln(`using FairyGUI;`);
    writer.writeln(`using FairyGUI.Utils;`);

    let binderName = modelName + 'Logic';
    writer.writeln();

    writer.writeln('public partial class %s : %s', binderName, "ItemLogic");
    writer.startBlock();

    writer.writeln('public override void onShow()');
    writer.startBlock();
    writer.writeln(`// Ctrl.log("[${modelName}] model 显示完成 ...");`);
    writer.endBlock();

    // writer.writeln('public override void onParseFromParent()');
    // writer.startBlock();
    // writer.writeln(`Ctrl.log("[${modelName}] model 从编辑器获取参数设置当前节点完成（包括自定义数据） ...");`);
    // writer.endBlock();

    // writer.writeln('public override void onUpdate(int dt)');
    // writer.startBlock();
    // writer.writeln('//更新 update ...');
    // writer.endBlock();

    // writer.writeln('public override void onDispose()');
    // writer.startBlock();
    // writer.writeln(`Ctrl.log("[${modelName}] model 销毁完成 ...");`);
    // writer.endBlock();

    writer.endBlock();
    console.log(`生成 - Item - 非自动 - 代码 -> ${binderName}`);
}

/**
 * 生成 model 对应的 logic.c# 文件
 * @param writer 
 * @param modelName 
 * @param exportCodePath 
 */
export function createItemLogicAutoCode(writer: CodeWriter, packageName: string, modelName: string) {

    let className = modelName + 'Logic';
    writer.writeln();

    writer.writeln('public partial class %s : %s', className, "ItemLogic");
    writer.startBlock();
    writer.writeln();
    writer.writeln(`/** 模块类型从定义 */`);
    writer.writeln(`public ${modelName} model => (${modelName}) _model;`);
    writer.writeln();

    // 构造函数
    writer.writeln(`public ${className}(string subModelName = "none"):base("${modelName}",subModelName)`);
    writer.startBlock();
    writer.endBlock();
    writer.writeln();

    writer.endBlock();

    console.log(`生成 - Item - 自动 - 代码 -> ${className}`);
}