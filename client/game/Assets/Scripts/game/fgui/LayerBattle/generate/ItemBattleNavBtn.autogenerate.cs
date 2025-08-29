/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemBattleNavBtn : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://7du4ub9hc56018" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemBattleNavBtn(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemBattleNavBtnLogic logic => (ItemBattleNavBtnLogic) _logic;

    public Controller stateController;
    public Controller typeContrller;
    public GGroup gAuto;
    public GGroup gSpeed;
    public ItemEffectObj effectComp;

    public ItemBattleNavBtn(string subName) : base(subName)
    {
        _logic = new ItemBattleNavBtnLogic(subName);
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
                typeContrller = GetControllerAt(1);
                gAuto = (GGroup)GetChildAt(4);
                gSpeed = (GGroup)GetChildAt(7);
                effectComp = (ItemEffectObj)GetChildAt(8);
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
    public static ItemBattleNavBtn create(string subModelName = ItemBattleNavBtn.KEYS.none)
    {
        string uuid = ItemBattleNavBtn.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemBattleNavBtn.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemBattleNavBtn;
    }

}

public partial class ItemBattleNavBtnLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemBattleNavBtn model => (ItemBattleNavBtn) _model;

    public ItemBattleNavBtnLogic(string subModelName = "none"):base("ItemBattleNavBtn",subModelName)
    {
    }

}