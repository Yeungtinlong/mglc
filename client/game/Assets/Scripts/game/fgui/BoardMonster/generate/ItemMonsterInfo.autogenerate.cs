/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemMonsterInfo : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://kc8a0uasnej27" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemMonsterInfo(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemMonsterInfoLogic logic => (ItemMonsterInfoLogic) _logic;

    public FGUILoader iconLoader;
    public FGUITextField nameLb;
    public FGUITextField descLb;
    public FGUITextField typeLb;
    public GGroup gType;

    public ItemMonsterInfo(string subName) : base(subName)
    {
        _logic = new ItemMonsterInfoLogic(subName);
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
                iconLoader = (FGUILoader)GetChildAt(0);
                nameLb = (FGUITextField)GetChildAt(1);
                descLb = (FGUITextField)GetChildAt(2);
                typeLb = (FGUITextField)GetChildAt(5);
                gType = (GGroup)GetChildAt(6);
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
    public static ItemMonsterInfo create(string subModelName = ItemMonsterInfo.KEYS.none)
    {
        string uuid = ItemMonsterInfo.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemMonsterInfo.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemMonsterInfo;
    }

}

public partial class ItemMonsterInfoLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemMonsterInfo model => (ItemMonsterInfo) _model;

    public ItemMonsterInfoLogic(string subModelName = "none"):base("ItemMonsterInfo",subModelName)
    {
    }

}