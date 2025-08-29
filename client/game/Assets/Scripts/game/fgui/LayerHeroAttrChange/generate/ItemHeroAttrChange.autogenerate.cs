/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemHeroAttrChange : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://nqd3by4mmdhm2" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemHeroAttrChange(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemHeroAttrChangeLogic logic => (ItemHeroAttrChangeLogic) _logic;

    public FGUITextField desLb;
    public FGUITextField oldVal;
    public FGUITextField newVal;

    public ItemHeroAttrChange(string subName) : base(subName)
    {
        _logic = new ItemHeroAttrChangeLogic(subName);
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
                desLb = (FGUITextField)GetChildAt(0);
                oldVal = (FGUITextField)GetChildAt(1);
                newVal = (FGUITextField)GetChildAt(2);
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
    public static ItemHeroAttrChange create(string subModelName = ItemHeroAttrChange.KEYS.none)
    {
        string uuid = ItemHeroAttrChange.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemHeroAttrChange.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemHeroAttrChange;
    }

}

public partial class ItemHeroAttrChangeLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemHeroAttrChange model => (ItemHeroAttrChange) _model;

    public ItemHeroAttrChangeLogic(string subModelName = "none"):base("ItemHeroAttrChange",subModelName)
    {
    }

}