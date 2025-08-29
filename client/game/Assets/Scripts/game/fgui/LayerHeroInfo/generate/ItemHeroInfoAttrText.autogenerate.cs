/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemHeroInfoAttrText : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://7qs1qymqfs12l" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemHeroInfoAttrText(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemHeroInfoAttrTextLogic logic => (ItemHeroInfoAttrTextLogic) _logic;

    public FGUILoader iconLoader;
    public FGUITextField valLb;

    public ItemHeroInfoAttrText(string subName) : base(subName)
    {
        _logic = new ItemHeroInfoAttrTextLogic(subName);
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
                valLb = (FGUITextField)GetChildAt(1);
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
    public static ItemHeroInfoAttrText create(string subModelName = ItemHeroInfoAttrText.KEYS.none)
    {
        string uuid = ItemHeroInfoAttrText.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemHeroInfoAttrText.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemHeroInfoAttrText;
    }

}

public partial class ItemHeroInfoAttrTextLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemHeroInfoAttrText model => (ItemHeroInfoAttrText) _model;

    public ItemHeroInfoAttrTextLogic(string subModelName = "none"):base("ItemHeroInfoAttrText",subModelName)
    {
    }

}