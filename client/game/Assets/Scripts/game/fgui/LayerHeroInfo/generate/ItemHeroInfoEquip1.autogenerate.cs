/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemHeroInfoEquip1 : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://7qs1qymqdgpp1i" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemHeroInfoEquip1(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemHeroInfoEquip1Logic logic => (ItemHeroInfoEquip1Logic) _logic;

    public Controller powerController;
    public ItemEquip equipComp;
    public GImage upIcon;
    public FGUITextField valLb;

    public ItemHeroInfoEquip1(string subName) : base(subName)
    {
        _logic = new ItemHeroInfoEquip1Logic(subName);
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
                powerController = GetControllerAt(1);
                equipComp = (ItemEquip)GetChildAt(0);
                upIcon = (GImage)GetChildAt(3);
                valLb = (FGUITextField)GetChildAt(5);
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
    public static ItemHeroInfoEquip1 create(string subModelName = ItemHeroInfoEquip1.KEYS.none)
    {
        string uuid = ItemHeroInfoEquip1.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemHeroInfoEquip1.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemHeroInfoEquip1;
    }

}

public partial class ItemHeroInfoEquip1Logic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemHeroInfoEquip1 model => (ItemHeroInfoEquip1) _model;

    public ItemHeroInfoEquip1Logic(string subModelName = "none"):base("ItemHeroInfoEquip1",subModelName)
    {
    }

}