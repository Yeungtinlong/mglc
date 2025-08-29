/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemBagResDetailFrom : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://mvewrdwzz4xli" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemBagResDetailFrom(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemBagResDetailFromLogic logic => (ItemBagResDetailFromLogic) _logic;

    public Controller typeController;
    public FGUIRichTextField titleLb;
    public GButton goBtn;
    public ItemAdBtn adBtn;

    public ItemBagResDetailFrom(string subName) : base(subName)
    {
        _logic = new ItemBagResDetailFromLogic(subName);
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
                titleLb = (FGUIRichTextField)GetChildAt(3);
                goBtn = (GButton)GetChildAt(4);
                adBtn = (ItemAdBtn)GetChildAt(6);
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
    public static ItemBagResDetailFrom create(string subModelName = ItemBagResDetailFrom.KEYS.none)
    {
        string uuid = ItemBagResDetailFrom.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemBagResDetailFrom.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemBagResDetailFrom;
    }

}

public partial class ItemBagResDetailFromLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemBagResDetailFrom model => (ItemBagResDetailFrom) _model;

    public ItemBagResDetailFromLogic(string subModelName = "none"):base("ItemBagResDetailFrom",subModelName)
    {
    }

}