/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemHeroInfoEquipDetailText : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://7qs1qymqdgpp1p" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemHeroInfoEquipDetailText(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemHeroInfoEquipDetailTextLogic logic => (ItemHeroInfoEquipDetailTextLogic) _logic;

    public Controller stateController;
    public FGUITextField textLb;

    public ItemHeroInfoEquipDetailText(string subName) : base(subName)
    {
        _logic = new ItemHeroInfoEquipDetailTextLogic(subName);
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
    public static ItemHeroInfoEquipDetailText create(string subModelName = ItemHeroInfoEquipDetailText.KEYS.none)
    {
        string uuid = ItemHeroInfoEquipDetailText.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemHeroInfoEquipDetailText.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemHeroInfoEquipDetailText;
    }

}

public partial class ItemHeroInfoEquipDetailTextLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemHeroInfoEquipDetailText model => (ItemHeroInfoEquipDetailText) _model;

    public ItemHeroInfoEquipDetailTextLogic(string subModelName = "none"):base("ItemHeroInfoEquipDetailText",subModelName)
    {
    }

}