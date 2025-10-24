/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemShopDiamonBuyBtn : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://112n83yxkcuse" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemShopDiamonBuyBtn(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemShopDiamonBuyBtnLogic logic => (ItemShopDiamonBuyBtnLogic) _logic;

    public FGUILoader iconLoader;
    public FGUITextField priceLb;
    public GGroup gMid;

    public ItemShopDiamonBuyBtn(string subName) : base(subName)
    {
        _logic = new ItemShopDiamonBuyBtnLogic(subName);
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
                iconLoader = (FGUILoader)GetChildAt(1);
                priceLb = (FGUITextField)GetChildAt(2);
                gMid = (GGroup)GetChildAt(3);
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
    public static ItemShopDiamonBuyBtn create(string subModelName = ItemShopDiamonBuyBtn.KEYS.none)
    {
        string uuid = ItemShopDiamonBuyBtn.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemShopDiamonBuyBtn.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemShopDiamonBuyBtn;
    }

}

public partial class ItemShopDiamonBuyBtnLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemShopDiamonBuyBtn model => (ItemShopDiamonBuyBtn) _model;

    public ItemShopDiamonBuyBtnLogic(string subModelName = "none"):base("ItemShopDiamonBuyBtn",subModelName)
    {
    }

}