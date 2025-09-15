/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemNavigationContent : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://17rozxrvrdoxa" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemNavigationContent(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemNavigationContentLogic logic => (ItemNavigationContentLogic) _logic;

    public Controller navigationController;
    public ItemNavigation shopBtn;
    public ItemNavigation turretBtn;
    public ItemNavigation battleBtn;
    public ItemNavigation trainBtn;
    public ItemNavigation heorBtn;

    public ItemNavigationContent(string subName) : base(subName)
    {
        _logic = new ItemNavigationContentLogic(subName);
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
                navigationController = GetControllerAt(0);
                shopBtn = (ItemNavigation)GetChildAt(0);
                turretBtn = (ItemNavigation)GetChildAt(1);
                battleBtn = (ItemNavigation)GetChildAt(2);
                trainBtn = (ItemNavigation)GetChildAt(3);
                heorBtn = (ItemNavigation)GetChildAt(4);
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
    public static ItemNavigationContent create(string subModelName = ItemNavigationContent.KEYS.none)
    {
        string uuid = ItemNavigationContent.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemNavigationContent.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemNavigationContent;
    }

}

public partial class ItemNavigationContentLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemNavigationContent model => (ItemNavigationContent) _model;

    public ItemNavigationContentLogic(string subModelName = "none"):base("ItemNavigationContent",subModelName)
    {
    }

}