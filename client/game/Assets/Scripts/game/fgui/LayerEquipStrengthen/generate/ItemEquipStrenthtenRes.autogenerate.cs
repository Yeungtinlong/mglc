/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemEquipStrenthtenRes : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://5b2c5njhnlwlf" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemEquipStrenthtenRes(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemEquipStrenthtenResLogic logic => (ItemEquipStrenthtenResLogic) _logic;

    public Controller typeContrlller;
    public Controller stateController;
    public ItemEquip equipComp;
    public ItemRes resComp;
    public GButton subtractBtn;

    public ItemEquipStrenthtenRes(string subName) : base(subName)
    {
        _logic = new ItemEquipStrenthtenResLogic(subName);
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
                typeContrlller = GetControllerAt(0);
                stateController = GetControllerAt(1);
                equipComp = (ItemEquip)GetChildAt(0);
                resComp = (ItemRes)GetChildAt(1);
                subtractBtn = (GButton)GetChildAt(3);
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
    public static ItemEquipStrenthtenRes create(string subModelName = ItemEquipStrenthtenRes.KEYS.none)
    {
        string uuid = ItemEquipStrenthtenRes.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemEquipStrenthtenRes.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemEquipStrenthtenRes;
    }

}

public partial class ItemEquipStrenthtenResLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemEquipStrenthtenRes model => (ItemEquipStrenthtenRes) _model;

    public ItemEquipStrenthtenResLogic(string subModelName = "none"):base("ItemEquipStrenthtenRes",subModelName)
    {
    }

}