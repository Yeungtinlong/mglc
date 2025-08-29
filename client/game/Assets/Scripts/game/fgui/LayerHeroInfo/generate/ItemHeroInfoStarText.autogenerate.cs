/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemHeroInfoStarText : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public const string big = "big";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "big", "ui://7qs1qymqhrojoy1okv" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.big], () => new ItemHeroInfoStarText(KEYS.big));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemHeroInfoStarTextLogic logic => (ItemHeroInfoStarTextLogic) _logic;

    public FGUITextField nameLb;
    public FGUITextField valLb;

    public ItemHeroInfoStarText(string subName) : base(subName)
    {
        _logic = new ItemHeroInfoStarTextLogic(subName);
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
            if (subName == KEYS.big)
            {
                nameLb = (FGUITextField)GetChildAt(0);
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
    public static ItemHeroInfoStarText create(string subModelName = ItemHeroInfoStarText.KEYS.none)
    {
        string uuid = ItemHeroInfoStarText.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemHeroInfoStarText.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemHeroInfoStarText;
    }

}

public partial class ItemHeroInfoStarTextLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemHeroInfoStarText model => (ItemHeroInfoStarText) _model;

    public ItemHeroInfoStarTextLogic(string subModelName = "none"):base("ItemHeroInfoStarText",subModelName)
    {
    }

}