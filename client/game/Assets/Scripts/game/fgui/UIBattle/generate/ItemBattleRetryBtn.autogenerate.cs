/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemBattleRetryBtn : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://6xofei9fk7ei2o" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemBattleRetryBtn(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemBattleRetryBtnLogic logic => (ItemBattleRetryBtnLogic) _logic;

    public FGUITextField titleLb;
    public FGUILoader iconLoader;
    public FGUITextField numLb;

    public ItemBattleRetryBtn(string subName) : base(subName)
    {
        _logic = new ItemBattleRetryBtnLogic(subName);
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
                titleLb = (FGUITextField)GetChildAt(1);
                iconLoader = (FGUILoader)GetChildAt(2);
                numLb = (FGUITextField)GetChildAt(3);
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
    public static ItemBattleRetryBtn create(string subModelName = ItemBattleRetryBtn.KEYS.none)
    {
        string uuid = ItemBattleRetryBtn.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemBattleRetryBtn.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemBattleRetryBtn;
    }

}

public partial class ItemBattleRetryBtnLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemBattleRetryBtn model => (ItemBattleRetryBtn) _model;

    public ItemBattleRetryBtnLogic(string subModelName = "none"):base("ItemBattleRetryBtn",subModelName)
    {
    }

}