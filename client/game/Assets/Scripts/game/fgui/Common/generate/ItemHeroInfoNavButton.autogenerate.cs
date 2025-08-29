/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemHeroInfoNavButton : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public const string style1 = "style1";
        public static SMap < string, string > uuidDict = new SMap<string, string>(2)
        {
            { "none", "ui://qqeb7ivjdgppoy1ojs" },
            { "style1", "ui://qqeb7ivjtijxoy1omb" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemHeroInfoNavButton(KEYS.none));
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.style1], () => new ItemHeroInfoNavButton(KEYS.style1));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemHeroInfoNavButtonLogic logic => (ItemHeroInfoNavButtonLogic) _logic;

    public FGUITextField selectedTitle;
    public ItemRedPoint redPoint;

    public ItemHeroInfoNavButton(string subName) : base(subName)
    {
        _logic = new ItemHeroInfoNavButtonLogic(subName);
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
                selectedTitle = (FGUITextField)GetChildAt(3);
                redPoint = (ItemRedPoint)GetChildAt(4);
            }
            else if (subName == KEYS.style1)
            {
                selectedTitle = (FGUITextField)GetChildAt(3);
                redPoint = (ItemRedPoint)GetChildAt(4);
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
    public static ItemHeroInfoNavButton create(string subModelName = ItemHeroInfoNavButton.KEYS.none)
    {
        string uuid = ItemHeroInfoNavButton.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemHeroInfoNavButton.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemHeroInfoNavButton;
    }

}

public partial class ItemHeroInfoNavButtonLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemHeroInfoNavButton model => (ItemHeroInfoNavButton) _model;

    public ItemHeroInfoNavButtonLogic(string subModelName = "none"):base("ItemHeroInfoNavButton",subModelName)
    {
    }

}