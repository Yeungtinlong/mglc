/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemLevelMonsterInfo : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://kc8a0uasoexvi" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemLevelMonsterInfo(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemLevelMonsterInfoLogic logic => (ItemLevelMonsterInfoLogic) _logic;

    public FGUILoader iconLoader;
    public FGUITextField nameLb;

    public ItemLevelMonsterInfo(string subName) : base(subName)
    {
        _logic = new ItemLevelMonsterInfoLogic(subName);
        _logic.bindModel(this);
        GameC.fgui.addItemLogic((ItemLogic)_logic);
    }

    public override void Dispose()
    {
        GameC.fgui.removeItemLogic(logic);
        logic.dispose();
        base.Dispose();
    }

    public override void ConstructFromXML(FairyGUI.Utils.XML xml)
    {
        base.ConstructFromXML(xml);

        try
        {
            if (subName == KEYS.none)
            {
                iconLoader = (FGUILoader)GetChildAt(1);
                nameLb = (FGUITextField)GetChildAt(2);
            }
        }
        catch (Exception e)
        {
            Ctrl.errorLog("[解析FGUI错误] 尝试重新导出fgui到unity项目");
        }
        logic.name = this.name;
        _logic.show();
    }

    /** 创建对象 */
    public static ItemLevelMonsterInfo create(string subModelName = ItemLevelMonsterInfo.KEYS.none)
    {
        string uuid = ItemLevelMonsterInfo.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemLevelMonsterInfo.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemLevelMonsterInfo;
    }

}

public partial class ItemLevelMonsterInfoLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemLevelMonsterInfo model => (ItemLevelMonsterInfo) _model;

    public ItemLevelMonsterInfoLogic(string subModelName = "none"):base("ItemLevelMonsterInfo",subModelName)
    {
    }

}