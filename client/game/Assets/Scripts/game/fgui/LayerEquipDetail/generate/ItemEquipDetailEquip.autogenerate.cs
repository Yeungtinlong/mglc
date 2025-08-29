/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemEquipDetailEquip : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://5ex3g0pchbmq9" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemEquipDetailEquip(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemEquipDetailEquipLogic logic => (ItemEquipDetailEquipLogic) _logic;

    public Controller powerController;
    public ItemEquip equipComp;
    public GImage upIcon;
    public FGUITextField valLb;

    public ItemEquipDetailEquip(string subName) : base(subName)
    {
        _logic = new ItemEquipDetailEquipLogic(subName);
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
                powerController = GetControllerAt(1);
                equipComp = (ItemEquip)GetChildAt(0);
                upIcon = (GImage)GetChildAt(3);
                valLb = (FGUITextField)GetChildAt(5);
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
    public static ItemEquipDetailEquip create(string subModelName = ItemEquipDetailEquip.KEYS.none)
    {
        string uuid = ItemEquipDetailEquip.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemEquipDetailEquip.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemEquipDetailEquip;
    }

}

public partial class ItemEquipDetailEquipLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemEquipDetailEquip model => (ItemEquipDetailEquip) _model;

    public ItemEquipDetailEquipLogic(string subModelName = "none"):base("ItemEquipDetailEquip",subModelName)
    {
    }

}