/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemEquipUnion : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://nlt2mg75ihrl3" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemEquipUnion(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemEquipUnionLogic logic => (ItemEquipUnionLogic) _logic;

    public Controller stateController;
    public Controller colorController;
    public FGUITextField unionLb;
    public FGUITextField levelLb;
    public GImage selectIcon;
    public ItemEffectObj effectObj;

    public ItemEquipUnion(string subName) : base(subName)
    {
        _logic = new ItemEquipUnionLogic(subName);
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
                colorController = GetControllerAt(1);
                unionLb = (FGUITextField)GetChildAt(2);
                levelLb = (FGUITextField)GetChildAt(4);
                selectIcon = (GImage)GetChildAt(5);
                effectObj = (ItemEffectObj)GetChildAt(6);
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
    public static ItemEquipUnion create(string subModelName = ItemEquipUnion.KEYS.none)
    {
        string uuid = ItemEquipUnion.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemEquipUnion.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemEquipUnion;
    }

}

public partial class ItemEquipUnionLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemEquipUnion model => (ItemEquipUnion) _model;

    public ItemEquipUnionLogic(string subModelName = "none"):base("ItemEquipUnion",subModelName)
    {
    }

}