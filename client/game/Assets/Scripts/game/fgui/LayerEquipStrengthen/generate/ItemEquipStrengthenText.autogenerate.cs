/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemEquipStrengthenText : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://5b2c5njhh9ofc" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemEquipStrengthenText(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemEquipStrengthenTextLogic logic => (ItemEquipStrengthenTextLogic) _logic;

    public Controller stateController;
    public Controller nextController;
    public Controller gradeController;
    public FGUITextField textLb;
    public GImage addIcon;
    public FGUITextField addVal;
    public FGUILoader gradeLoader;
    public FGUITextField numLb;
    public GGroup levelGroup;

    public ItemEquipStrengthenText(string subName) : base(subName)
    {
        _logic = new ItemEquipStrengthenTextLogic(subName);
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
                nextController = GetControllerAt(1);
                gradeController = GetControllerAt(2);
                textLb = (FGUITextField)GetChildAt(0);
                addIcon = (GImage)GetChildAt(1);
                addVal = (FGUITextField)GetChildAt(2);
                gradeLoader = (FGUILoader)GetChildAt(3);
                numLb = (FGUITextField)GetChildAt(5);
                levelGroup = (GGroup)GetChildAt(6);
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
    public static ItemEquipStrengthenText create(string subModelName = ItemEquipStrengthenText.KEYS.none)
    {
        string uuid = ItemEquipStrengthenText.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemEquipStrengthenText.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemEquipStrengthenText;
    }

}

public partial class ItemEquipStrengthenTextLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemEquipStrengthenText model => (ItemEquipStrengthenText) _model;

    public ItemEquipStrengthenTextLogic(string subModelName = "none"):base("ItemEquipStrengthenText",subModelName)
    {
    }

}