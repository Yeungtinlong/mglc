/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemHeroInfoEquipAttrText : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://7qs1qymqg3kxoy1ok7" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemHeroInfoEquipAttrText(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemHeroInfoEquipAttrTextLogic logic => (ItemHeroInfoEquipAttrTextLogic) _logic;

    public Controller stateController;
    public FGUITextField textLb;

    public ItemHeroInfoEquipAttrText(string subName) : base(subName)
    {
        _logic = new ItemHeroInfoEquipAttrTextLogic(subName);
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
                stateController = GetControllerAt(0);
                textLb = (FGUITextField)GetChildAt(0);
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
    public static ItemHeroInfoEquipAttrText create(string subModelName = ItemHeroInfoEquipAttrText.KEYS.none)
    {
        string uuid = ItemHeroInfoEquipAttrText.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemHeroInfoEquipAttrText.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemHeroInfoEquipAttrText;
    }

}

public partial class ItemHeroInfoEquipAttrTextLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemHeroInfoEquipAttrText model => (ItemHeroInfoEquipAttrText) _model;

    public ItemHeroInfoEquipAttrTextLogic(string subModelName = "none"):base("ItemHeroInfoEquipAttrText",subModelName)
    {
    }

}