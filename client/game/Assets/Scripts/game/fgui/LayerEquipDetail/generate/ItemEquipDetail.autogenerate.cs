/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemEquipDetail : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://5ex3g0pch9of2" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemEquipDetail(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemEquipDetailLogic logic => (ItemEquipDetailLogic) _logic;

    public ItemEquip equipComp;
    public FGUITextField nameLb;
    public FGUILoader qualityLoader;
    public GList mainAttrList;
    public GList minorAttrList;
    public GButton strengthenBtn;
    public GButton putOnBtn;
    public GButton takeOffBtn;
    public GButton replaceBtn;

    public ItemEquipDetail(string subName) : base(subName)
    {
        _logic = new ItemEquipDetailLogic(subName);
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
                equipComp = (ItemEquip)GetChildAt(1);
                nameLb = (FGUITextField)GetChildAt(2);
                qualityLoader = (FGUILoader)GetChildAt(3);
                mainAttrList = (GList)GetChildAt(6);
                minorAttrList = (GList)GetChildAt(7);
                strengthenBtn = (GButton)GetChildAt(8);
                putOnBtn = (GButton)GetChildAt(9);
                takeOffBtn = (GButton)GetChildAt(10);
                replaceBtn = (GButton)GetChildAt(11);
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
    public static ItemEquipDetail create(string subModelName = ItemEquipDetail.KEYS.none)
    {
        string uuid = ItemEquipDetail.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemEquipDetail.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemEquipDetail;
    }

}

public partial class ItemEquipDetailLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemEquipDetail model => (ItemEquipDetail) _model;

    public ItemEquipDetailLogic(string subModelName = "none"):base("ItemEquipDetail",subModelName)
    {
    }

}