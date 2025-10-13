/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemBattleTurretSelect : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://6xofei9fkerus" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemBattleTurretSelect(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemBattleTurretSelectLogic logic => (ItemBattleTurretSelectLogic) _logic;

    public FGUITextField numLb;

    public ItemBattleTurretSelect(string subName) : base(subName)
    {
        _logic = new ItemBattleTurretSelectLogic(subName);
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
                numLb = (FGUITextField)GetChildAt(2);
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
    public static ItemBattleTurretSelect create(string subModelName = ItemBattleTurretSelect.KEYS.none)
    {
        string uuid = ItemBattleTurretSelect.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemBattleTurretSelect.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemBattleTurretSelect;
    }

}

public partial class ItemBattleTurretSelectLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemBattleTurretSelect model => (ItemBattleTurretSelect) _model;

    public ItemBattleTurretSelectLogic(string subModelName = "none"):base("ItemBattleTurretSelect",subModelName)
    {
    }

}