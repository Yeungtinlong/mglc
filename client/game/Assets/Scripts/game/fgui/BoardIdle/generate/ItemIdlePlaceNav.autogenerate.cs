/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemIdlePlaceNav : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://avgz2o7vbb9e8" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemIdlePlaceNav(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemIdlePlaceNavLogic logic => (ItemIdlePlaceNavLogic) _logic;

    public GImage prevArrowImg;
    public GImage nextArrowImg;
    public ItemIdlePlaceBtn place1Btn;
    public ItemIdlePlaceBtn place2Btn;
    public ItemIdlePlaceBtn place3Btn;
    public ItemIdlePlaceBtn place4Btn;
    public GList resList;

    public ItemIdlePlaceNav(string subName) : base(subName)
    {
        _logic = new ItemIdlePlaceNavLogic(subName);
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
                prevArrowImg = (GImage)GetChildAt(0);
                nextArrowImg = (GImage)GetChildAt(1);
                place1Btn = (ItemIdlePlaceBtn)GetChildAt(2);
                place2Btn = (ItemIdlePlaceBtn)GetChildAt(3);
                place3Btn = (ItemIdlePlaceBtn)GetChildAt(4);
                place4Btn = (ItemIdlePlaceBtn)GetChildAt(5);
                resList = (GList)GetChildAt(6);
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
    public static ItemIdlePlaceNav create(string subModelName = ItemIdlePlaceNav.KEYS.none)
    {
        string uuid = ItemIdlePlaceNav.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemIdlePlaceNav.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemIdlePlaceNav;
    }

}

public partial class ItemIdlePlaceNavLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemIdlePlaceNav model => (ItemIdlePlaceNav) _model;

    public ItemIdlePlaceNavLogic(string subModelName = "none"):base("ItemIdlePlaceNav",subModelName)
    {
    }

}