/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemHeroInfoEquip : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://7qs1qymqfjv6a" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemHeroInfoEquip(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemHeroInfoEquipLogic logic => (ItemHeroInfoEquipLogic) _logic;

    public Controller stateController;
    public Controller typeController;
    public ItemEquip equipComp;
    public FGUITextField levelLb;
    public GImage selectIcon;
    public ItemRedPoint redPoint;
    public ItemEffectObj effectObj;

    public ItemHeroInfoEquip(string subName) : base(subName)
    {
        _logic = new ItemHeroInfoEquipLogic(subName);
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
                equipComp = (ItemEquip)GetChildAt(4);
                levelLb = (FGUITextField)GetChildAt(5);
                selectIcon = (GImage)GetChildAt(6);
                redPoint = (ItemRedPoint)GetChildAt(7);
                effectObj = (ItemEffectObj)GetChildAt(8);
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
    public static ItemHeroInfoEquip create(string subModelName = ItemHeroInfoEquip.KEYS.none)
    {
        string uuid = ItemHeroInfoEquip.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemHeroInfoEquip.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemHeroInfoEquip;
    }

}

public partial class ItemHeroInfoEquipLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemHeroInfoEquip model => (ItemHeroInfoEquip) _model;

    public ItemHeroInfoEquipLogic(string subModelName = "none"):base("ItemHeroInfoEquip",subModelName)
    {
    }

}