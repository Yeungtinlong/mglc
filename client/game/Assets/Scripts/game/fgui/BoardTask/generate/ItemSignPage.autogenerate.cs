/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemSignPage : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://374je6k7kh1ld" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemSignPage(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemSignPageLogic logic => (ItemSignPageLogic) _logic;

    public GList signList;
    public FGUITextField dayLb;
    public GList rewardList;

    public ItemSignPage(string subName) : base(subName)
    {
        _logic = new ItemSignPageLogic(subName);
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
                signList = (GList)GetChildAt(0);
                dayLb = (FGUITextField)GetChildAt(2);
                rewardList = (GList)GetChildAt(3);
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
    public static ItemSignPage create(string subModelName = ItemSignPage.KEYS.none)
    {
        string uuid = ItemSignPage.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemSignPage.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemSignPage;
    }

}

public partial class ItemSignPageLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemSignPage model => (ItemSignPage) _model;

    public ItemSignPageLogic(string subModelName = "none"):base("ItemSignPage",subModelName)
    {
    }

}