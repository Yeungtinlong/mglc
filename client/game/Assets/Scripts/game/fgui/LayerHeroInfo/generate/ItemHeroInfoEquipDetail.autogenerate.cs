/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemHeroInfoEquipDetail : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://7qs1qymqdgpp1l" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemHeroInfoEquipDetail(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemHeroInfoEquipDetailLogic logic => (ItemHeroInfoEquipDetailLogic) _logic;

    public Controller stateController;
    public Controller typeController;
    public FGUITextField currentLb;
    public ItemEquip equipComp;
    public FGUITextField nameLb;
    public FGUILoader qualityLoader;
    public GList mainAttrList;
    public GList minorAttrList;
    public GButton strengthenBtn;
    public GButton putOnBtn;
    public GButton takeOffBtn;
    public GButton replaceBtn;
    public GGroup gBtn;
    public FGUILoader iconLocader;

    public ItemHeroInfoEquipDetail(string subName) : base(subName)
    {
        _logic = new ItemHeroInfoEquipDetailLogic(subName);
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
                typeController = GetControllerAt(1);
                currentLb = (FGUITextField)GetChildAt(1);
                equipComp = (ItemEquip)GetChildAt(2);
                nameLb = (FGUITextField)GetChildAt(3);
                qualityLoader = (FGUILoader)GetChildAt(4);
                mainAttrList = (GList)GetChildAt(5);
                minorAttrList = (GList)GetChildAt(6);
                strengthenBtn = (GButton)GetChildAt(7);
                putOnBtn = (GButton)GetChildAt(8);
                takeOffBtn = (GButton)GetChildAt(9);
                replaceBtn = (GButton)GetChildAt(10);
                gBtn = (GGroup)GetChildAt(11);
                iconLocader = (FGUILoader)GetChildAt(12);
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
    public static ItemHeroInfoEquipDetail create(string subModelName = ItemHeroInfoEquipDetail.KEYS.none)
    {
        string uuid = ItemHeroInfoEquipDetail.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemHeroInfoEquipDetail.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemHeroInfoEquipDetail;
    }

}

public partial class ItemHeroInfoEquipDetailLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemHeroInfoEquipDetail model => (ItemHeroInfoEquipDetail) _model;

    public ItemHeroInfoEquipDetailLogic(string subModelName = "none"):base("ItemHeroInfoEquipDetail",subModelName)
    {
    }

}