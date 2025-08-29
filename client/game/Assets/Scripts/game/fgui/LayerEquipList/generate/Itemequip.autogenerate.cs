/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemEquip : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://5gkfwwzph9of3" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemEquip(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemEquipLogic logic => (ItemEquipLogic) _logic;

    public Controller nameController;
    public FGUILoader qualityLoader;
    public FGUILoader iconLoader;
    public GImage newIcon;
    public FGUILoader headLoader;
    public GGroup headGroup;
    public FGUITextField levelLb;
    public FGUITextField nameLb;
    public ItemRedPoint redPoint;

    public ItemEquip(string subName) : base(subName)
    {
        _logic = new ItemEquipLogic(subName);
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
                nameController = GetControllerAt(0);
                qualityLoader = (FGUILoader)GetChildAt(0);
                iconLoader = (FGUILoader)GetChildAt(1);
                newIcon = (GImage)GetChildAt(2);
                headLoader = (FGUILoader)GetChildAt(4);
                headGroup = (GGroup)GetChildAt(5);
                levelLb = (FGUITextField)GetChildAt(6);
                nameLb = (FGUITextField)GetChildAt(7);
                redPoint = (ItemRedPoint)GetChildAt(8);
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
    public static ItemEquip create(string subModelName = ItemEquip.KEYS.none)
    {
        string uuid = ItemEquip.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemEquip.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemEquip;
    }

}

public partial class ItemEquipLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemEquip model => (ItemEquip) _model;

    public ItemEquipLogic(string subModelName = "none"):base("ItemEquip",subModelName)
    {
    }

}