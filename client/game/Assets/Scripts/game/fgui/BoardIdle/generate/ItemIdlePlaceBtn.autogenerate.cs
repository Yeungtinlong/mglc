/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemIdlePlaceBtn : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://avgz2o7vu93t3" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemIdlePlaceBtn(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemIdlePlaceBtnLogic logic => (ItemIdlePlaceBtnLogic) _logic;

    public Controller stateController;
    public FGUITextField placeLb;

    public ItemIdlePlaceBtn(string subName) : base(subName)
    {
        _logic = new ItemIdlePlaceBtnLogic(subName);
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
                placeLb = (FGUITextField)GetChildAt(1);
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
    public static ItemIdlePlaceBtn create(string subModelName = ItemIdlePlaceBtn.KEYS.none)
    {
        string uuid = ItemIdlePlaceBtn.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemIdlePlaceBtn.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemIdlePlaceBtn;
    }

}

public partial class ItemIdlePlaceBtnLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemIdlePlaceBtn model => (ItemIdlePlaceBtn) _model;

    public ItemIdlePlaceBtnLogic(string subModelName = "none"):base("ItemIdlePlaceBtn",subModelName)
    {
    }

}