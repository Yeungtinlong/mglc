/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemShopDayRewardBtn : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://112n83yxkcusa" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemShopDayRewardBtn(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemShopDayRewardBtnLogic logic => (ItemShopDayRewardBtnLogic) _logic;

    public FGUITextField titleLb;

    public ItemShopDayRewardBtn(string subName) : base(subName)
    {
        _logic = new ItemShopDayRewardBtnLogic(subName);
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
    public static ItemShopDayRewardBtn create(string subModelName = ItemShopDayRewardBtn.KEYS.none)
    {
        string uuid = ItemShopDayRewardBtn.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemShopDayRewardBtn.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemShopDayRewardBtn;
    }

}

public partial class ItemShopDayRewardBtnLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemShopDayRewardBtn model => (ItemShopDayRewardBtn) _model;

    public ItemShopDayRewardBtnLogic(string subModelName = "none"):base("ItemShopDayRewardBtn",subModelName)
    {
    }

}