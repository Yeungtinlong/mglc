/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemTurretAttr : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://17jkdhz6kh1lk" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemTurretAttr(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemTurretAttrLogic logic => (ItemTurretAttrLogic) _logic;

    public GImage bg1Img;
    public GImage bg2Img;
    public FGUITextField attrLb;
    public FGUITextField attrValLb;

    public ItemTurretAttr(string subName) : base(subName)
    {
        _logic = new ItemTurretAttrLogic(subName);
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
                bg1Img = (GImage)GetChildAt(0);
                bg2Img = (GImage)GetChildAt(1);
                attrLb = (FGUITextField)GetChildAt(2);
                attrValLb = (FGUITextField)GetChildAt(3);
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
    public static ItemTurretAttr create(string subModelName = ItemTurretAttr.KEYS.none)
    {
        string uuid = ItemTurretAttr.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemTurretAttr.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemTurretAttr;
    }

}

public partial class ItemTurretAttrLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemTurretAttr model => (ItemTurretAttr) _model;

    public ItemTurretAttrLogic(string subModelName = "none"):base("ItemTurretAttr",subModelName)
    {
    }

}