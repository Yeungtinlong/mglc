/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemEquipStrengthenTop : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://5b2c5njhh9ofb" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemEquipStrengthenTop(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemEquipStrengthenTopLogic logic => (ItemEquipStrengthenTopLogic) _logic;

    public ItemEquip equipComp;

    public ItemEquipStrengthenTop(string subName) : base(subName)
    {
        _logic = new ItemEquipStrengthenTopLogic(subName);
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
                equipComp = (ItemEquip)GetChildAt(2);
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
    public static ItemEquipStrengthenTop create(string subModelName = ItemEquipStrengthenTop.KEYS.none)
    {
        string uuid = ItemEquipStrengthenTop.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemEquipStrengthenTop.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemEquipStrengthenTop;
    }

}

public partial class ItemEquipStrengthenTopLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemEquipStrengthenTop model => (ItemEquipStrengthenTop) _model;

    public ItemEquipStrengthenTopLogic(string subModelName = "none"):base("ItemEquipStrengthenTop",subModelName)
    {
    }

}