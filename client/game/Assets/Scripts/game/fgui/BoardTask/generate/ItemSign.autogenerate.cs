/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemSign : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://374je6k7kh1l9" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemSign(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemSignLogic logic => (ItemSignLogic) _logic;

    public Controller stateController;
    public FGUITextField receiveLb;
    public GGroup gCan;
    public FGUITextField dayLb;
    public ItemReward rewardComp;
    public GGroup gHas;

    public ItemSign(string subName) : base(subName)
    {
        _logic = new ItemSignLogic(subName);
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
                receiveLb = (FGUITextField)GetChildAt(2);
                gCan = (GGroup)GetChildAt(3);
                dayLb = (FGUITextField)GetChildAt(5);
                rewardComp = (ItemReward)GetChildAt(6);
                gHas = (GGroup)GetChildAt(9);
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
    public static ItemSign create(string subModelName = ItemSign.KEYS.none)
    {
        string uuid = ItemSign.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemSign.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemSign;
    }

}

public partial class ItemSignLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemSign model => (ItemSign) _model;

    public ItemSignLogic(string subModelName = "none"):base("ItemSign",subModelName)
    {
    }

}