/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemTicketShop : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://uffsyas7k7ei5" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemTicketShop(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemTicketShopLogic logic => (ItemTicketShopLogic) _logic;

    public Controller btnController;
    public FGUILoader iconLoader;
    public FGUITextField numLb;
    public ItemShareBtn shareBtn;
    public ItemDiamondBuyBtn diamondBtn;
    public ItemAdBuyBtn adBtn;
    public ItemOverBuyBtn overBtn;

    public ItemTicketShop(string subName) : base(subName)
    {
        _logic = new ItemTicketShopLogic(subName);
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
                btnController = GetControllerAt(0);
                iconLoader = (FGUILoader)GetChildAt(2);
                numLb = (FGUITextField)GetChildAt(3);
                shareBtn = (ItemShareBtn)GetChildAt(4);
                diamondBtn = (ItemDiamondBuyBtn)GetChildAt(5);
                adBtn = (ItemAdBuyBtn)GetChildAt(6);
                overBtn = (ItemOverBuyBtn)GetChildAt(7);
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
    public static ItemTicketShop create(string subModelName = ItemTicketShop.KEYS.none)
    {
        string uuid = ItemTicketShop.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemTicketShop.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemTicketShop;
    }

}

public partial class ItemTicketShopLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemTicketShop model => (ItemTicketShop) _model;

    public ItemTicketShopLogic(string subModelName = "none"):base("ItemTicketShop",subModelName)
    {
    }

}