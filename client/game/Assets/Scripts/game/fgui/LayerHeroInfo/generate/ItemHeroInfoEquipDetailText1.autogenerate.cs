/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemHeroInfoEquipDetailText1 : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://7qs1qymqdgpp1r" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemHeroInfoEquipDetailText1(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemHeroInfoEquipDetailText1Logic logic => (ItemHeroInfoEquipDetailText1Logic) _logic;

    public Controller gradeController;
    public FGUITextField textLb;
    public FGUITextField descLb;
    public FGUITextField numLb;
    public GGroup levelGroup;
    public FGUILoader gradeLoader;

    public ItemHeroInfoEquipDetailText1(string subName) : base(subName)
    {
        _logic = new ItemHeroInfoEquipDetailText1Logic(subName);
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
                gradeController = GetControllerAt(0);
                textLb = (FGUITextField)GetChildAt(0);
                descLb = (FGUITextField)GetChildAt(1);
                numLb = (FGUITextField)GetChildAt(3);
                levelGroup = (GGroup)GetChildAt(4);
                gradeLoader = (FGUILoader)GetChildAt(5);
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
    public static ItemHeroInfoEquipDetailText1 create(string subModelName = ItemHeroInfoEquipDetailText1.KEYS.none)
    {
        string uuid = ItemHeroInfoEquipDetailText1.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemHeroInfoEquipDetailText1.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemHeroInfoEquipDetailText1;
    }

}

public partial class ItemHeroInfoEquipDetailText1Logic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemHeroInfoEquipDetailText1 model => (ItemHeroInfoEquipDetailText1) _model;

    public ItemHeroInfoEquipDetailText1Logic(string subModelName = "none"):base("ItemHeroInfoEquipDetailText1",subModelName)
    {
    }

}