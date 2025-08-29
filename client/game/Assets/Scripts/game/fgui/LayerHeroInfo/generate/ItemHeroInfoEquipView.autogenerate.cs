/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemHeroInfoEquipView : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://7qs1qymqfjv6c" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemHeroInfoEquipView(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemHeroInfoEquipViewLogic logic => (ItemHeroInfoEquipViewLogic) _logic;

    public Controller unionController;
    public GList attrList;
    public ItemHeroInfoEquip equip1;
    public ItemHeroInfoEquip equip2;
    public ItemHeroInfoEquip equip3;
    public ItemHeroInfoEquip equip4;
    public ItemHeroInfoEquip equip5;
    public ItemHeroInfoEquip equip6;
    public GGroup equipGroup;
    public FGUITextField unionLb;
    public GComponent unionBtn;
    public ItemRedPoint unionRedPoint;
    public Transition t0;
    public Transition t2;

    public ItemHeroInfoEquipView(string subName) : base(subName)
    {
        _logic = new ItemHeroInfoEquipViewLogic(subName);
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
                unionController = GetControllerAt(0);
                attrList = (GList)GetChildAt(0);
                equip1 = (ItemHeroInfoEquip)GetChildAt(6);
                equip2 = (ItemHeroInfoEquip)GetChildAt(7);
                equip3 = (ItemHeroInfoEquip)GetChildAt(8);
                equip4 = (ItemHeroInfoEquip)GetChildAt(9);
                equip5 = (ItemHeroInfoEquip)GetChildAt(10);
                equip6 = (ItemHeroInfoEquip)GetChildAt(11);
                equipGroup = (GGroup)GetChildAt(12);
                unionLb = (FGUITextField)GetChildAt(14);
                unionBtn = (GComponent)GetChildAt(15);
                unionRedPoint = (ItemRedPoint)GetChildAt(16);
                t0 = GetTransitionAt(0);
                t2 = GetTransitionAt(1);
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
    public static ItemHeroInfoEquipView create(string subModelName = ItemHeroInfoEquipView.KEYS.none)
    {
        string uuid = ItemHeroInfoEquipView.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemHeroInfoEquipView.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemHeroInfoEquipView;
    }

}

public partial class ItemHeroInfoEquipViewLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemHeroInfoEquipView model => (ItemHeroInfoEquipView) _model;

    public ItemHeroInfoEquipViewLogic(string subModelName = "none"):base("ItemHeroInfoEquipView",subModelName)
    {
    }

}