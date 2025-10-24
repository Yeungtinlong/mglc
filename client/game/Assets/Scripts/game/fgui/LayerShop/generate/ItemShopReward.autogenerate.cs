/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemShopReward : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://112n83yxkcush" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemShopReward(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemShopRewardLogic logic => (ItemShopRewardLogic) _logic;

    public Controller btnController;
    public FGUITextField nameLb;
    public FGUILoader iconLoader;
    public FGUITextField numLb;
    public ItemShopDiamonBuyBtn diamondBuyBtn;
    public ItemShopShareBtn shareBuyBtn;
    public GButton buyOverBtn;
    public ItemShopAdBuyBtn adBuyBtn;
    public FGUITextField disacountLb;
    public GGroup gDiscount;

    public ItemShopReward(string subName) : base(subName)
    {
        _logic = new ItemShopRewardLogic(subName);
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
                nameLb = (FGUITextField)GetChildAt(2);
                iconLoader = (FGUILoader)GetChildAt(3);
                numLb = (FGUITextField)GetChildAt(4);
                diamondBuyBtn = (ItemShopDiamonBuyBtn)GetChildAt(5);
                shareBuyBtn = (ItemShopShareBtn)GetChildAt(6);
                buyOverBtn = (GButton)GetChildAt(7);
                adBuyBtn = (ItemShopAdBuyBtn)GetChildAt(8);
                disacountLb = (FGUITextField)GetChildAt(10);
                gDiscount = (GGroup)GetChildAt(11);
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
    public static ItemShopReward create(string subModelName = ItemShopReward.KEYS.none)
    {
        string uuid = ItemShopReward.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemShopReward.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemShopReward;
    }

}

public partial class ItemShopRewardLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemShopReward model => (ItemShopReward) _model;

    public ItemShopRewardLogic(string subModelName = "none"):base("ItemShopReward",subModelName)
    {
    }

}