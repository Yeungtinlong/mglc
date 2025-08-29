import { FairyEditor, FairyGUI, System } from "csharp";
import { isHaveClass } from "./CacheCurCLass";

export class EditorUtils {


    public static init() {
    }

    public static getUserType(handler: FairyEditor.PublishHandler, memberInfo: FairyEditor.PublishHandler.MemberInfo) {
        let value = this._getUserType(handler, memberInfo);
        return value;
    }

    /**
     * 获取用户类型
     * @param memberInfo 
     */
    public static _getUserType(handler: FairyEditor.PublishHandler, memberInfo: FairyEditor.PublishHandler.MemberInfo): string {

        // console.log(memberInfo.varName
        //     + " => " + memberInfo.res?.type
        //     + " " + memberInfo.type
        //     + " " + memberInfo.res?.name
        //     + " " + memberInfo.res?.exported
        // );

        if (memberInfo.res) {
            let resName = memberInfo.res.name;
            if (resName.split("@").length > 1) {
                resName = resName.split("@")[0];
            }
            if (handler.pkg.name == memberInfo.res.owner.name) {
                if (isHaveClass(resName)) {
                    // console.log(`当前pkg下存在：${resName}`);
                    return resName;
                }
                else {
                    // console.log(`当前不存在：${resName}`);
                }
            }

            let exportCodePath = handler.exportCodePath + '/' + handler.ToFilename(memberInfo.res.owner.name);
            let findTargetClassName = `${exportCodePath}/${resName}Logic.cs`;
            if (System.IO.File.Exists(findTargetClassName)) {
                // console.log(`其他pkg下存在：pkg:${memberInfo.res.owner.name} -> item:${resName}`);
                return resName;
            }
            else {
                // console.log(`其他pkg不存在：${resName}`);
            }
        }
        else {
            // console.log(`不存在res：${memberInfo.varName}`);
        }

        // console.log(`变量：${memberInfo.varName} 类型：${memberInfo.type}`);


        return memberInfo.type;
    }
}