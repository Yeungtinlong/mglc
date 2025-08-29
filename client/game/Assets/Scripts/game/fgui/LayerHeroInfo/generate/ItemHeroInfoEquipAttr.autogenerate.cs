/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemHeroInfoEquipAttr : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://7qs1qymqesydoy1ok5" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemHeroInfoEquipAttr(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemHeroInfoEquipAttrLogic logic => (ItemHeroInfoEquipAttrLogic) _logic;

    public FGUITextField nameLb;
    public GList attrList;

    public ItemHeroInfoEquipAttr(string subName) : base(subName)
    {
        _logic = new ItemHeroInfoEquipAttrLogic(subName);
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
                nameLb = (FGUITextField)GetChildAt(0);
                attrList = (GList)GetChildAt(2);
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
    public static ItemHeroInfoEquipAttr create(string subModelName = ItemHeroInfoEquipAttr.KEYS.none)
    {
        string uuid = ItemHeroInfoEquipAttr.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemHeroInfoEquipAttr.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemHeroInfoEquipAttr;
    }

}

public partial class ItemHeroInfoEquipAttrLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemHeroInfoEquipAttr model => (ItemHeroInfoEquipAttr) _model;

    public ItemHeroInfoEquipAttrLogic(string subModelName = "none"):base("ItemHeroInfoEquipAttr",subModelName)
    {
    }

}