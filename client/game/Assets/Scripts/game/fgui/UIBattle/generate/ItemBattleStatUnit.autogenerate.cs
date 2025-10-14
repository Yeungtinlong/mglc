/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemBattleStatUnit : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://6xofei9fnej21l" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemBattleStatUnit(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemBattleStatUnitLogic logic => (ItemBattleStatUnitLogic) _logic;

    public GImage proImg;
    public FGUILoader iconLoader;
    public FGUITextField nameLb;
    public FGUITextField val1Lb;
    public FGUITextField val2Lb;

    public ItemBattleStatUnit(string subName) : base(subName)
    {
        _logic = new ItemBattleStatUnitLogic(subName);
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
                proImg = (GImage)GetChildAt(1);
                iconLoader = (FGUILoader)GetChildAt(3);
                nameLb = (FGUITextField)GetChildAt(4);
                val1Lb = (FGUITextField)GetChildAt(5);
                val2Lb = (FGUITextField)GetChildAt(6);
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
    public static ItemBattleStatUnit create(string subModelName = ItemBattleStatUnit.KEYS.none)
    {
        string uuid = ItemBattleStatUnit.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemBattleStatUnit.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemBattleStatUnit;
    }

}

public partial class ItemBattleStatUnitLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemBattleStatUnit model => (ItemBattleStatUnit) _model;

    public ItemBattleStatUnitLogic(string subModelName = "none"):base("ItemBattleStatUnit",subModelName)
    {
    }

}