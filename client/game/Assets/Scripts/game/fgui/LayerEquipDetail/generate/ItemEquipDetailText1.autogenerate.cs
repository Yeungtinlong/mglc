/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemEquipDetailText1 : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://5ex3g0pch9of7" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemEquipDetailText1(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemEquipDetailText1Logic logic => (ItemEquipDetailText1Logic) _logic;

    public FGUITextField textLb;
    public FGUITextField descLb;
    public FGUITextField numLb;
    public GGroup levelGroup;

    public ItemEquipDetailText1(string subName) : base(subName)
    {
        _logic = new ItemEquipDetailText1Logic(subName);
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
                textLb = (FGUITextField)GetChildAt(0);
                descLb = (FGUITextField)GetChildAt(1);
                numLb = (FGUITextField)GetChildAt(3);
                levelGroup = (GGroup)GetChildAt(4);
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
    public static ItemEquipDetailText1 create(string subModelName = ItemEquipDetailText1.KEYS.none)
    {
        string uuid = ItemEquipDetailText1.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemEquipDetailText1.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemEquipDetailText1;
    }

}

public partial class ItemEquipDetailText1Logic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemEquipDetailText1 model => (ItemEquipDetailText1) _model;

    public ItemEquipDetailText1Logic(string subModelName = "none"):base("ItemEquipDetailText1",subModelName)
    {
    }

}