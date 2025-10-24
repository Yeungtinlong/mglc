/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemShopAdBuyBtn : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://qqeb7ivjkcusi" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemShopAdBuyBtn(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemShopAdBuyBtnLogic logic => (ItemShopAdBuyBtnLogic) _logic;

    public FGUILoader iconLoader;
    public FGUITextField priceLb;
    public GGroup gMid;

    public ItemShopAdBuyBtn(string subName) : base(subName)
    {
        _logic = new ItemShopAdBuyBtnLogic(subName);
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
    public static ItemShopAdBuyBtn create(string subModelName = ItemShopAdBuyBtn.KEYS.none)
    {
        string uuid = ItemShopAdBuyBtn.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemShopAdBuyBtn.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemShopAdBuyBtn;
    }

}

public partial class ItemShopAdBuyBtnLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemShopAdBuyBtn model => (ItemShopAdBuyBtn) _model;

    public ItemShopAdBuyBtnLogic(string subModelName = "none"):base("ItemShopAdBuyBtn",subModelName)
    {
    }

}