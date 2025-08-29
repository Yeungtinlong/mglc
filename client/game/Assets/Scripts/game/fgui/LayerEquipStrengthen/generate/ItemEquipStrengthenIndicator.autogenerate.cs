/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemEquipStrengthenIndicator : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://5b2c5njhhc7mo" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemEquipStrengthenIndicator(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemEquipStrengthenIndicatorLogic logic => (ItemEquipStrengthenIndicatorLogic) _logic;

    public Controller typeController;
    public Controller stateController;

    public ItemEquipStrengthenIndicator(string subName) : base(subName)
    {
        _logic = new ItemEquipStrengthenIndicatorLogic(subName);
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
                typeController = GetControllerAt(0);
                stateController = GetControllerAt(1);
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
    public static ItemEquipStrengthenIndicator create(string subModelName = ItemEquipStrengthenIndicator.KEYS.none)
    {
        string uuid = ItemEquipStrengthenIndicator.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemEquipStrengthenIndicator.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemEquipStrengthenIndicator;
    }

}

public partial class ItemEquipStrengthenIndicatorLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemEquipStrengthenIndicator model => (ItemEquipStrengthenIndicator) _model;

    public ItemEquipStrengthenIndicatorLogic(string subModelName = "none"):base("ItemEquipStrengthenIndicator",subModelName)
    {
    }

}