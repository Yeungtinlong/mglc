/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemDiamondBuyBtn : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://qqeb7ivjk7ei4" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemDiamondBuyBtn(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemDiamondBuyBtnLogic logic => (ItemDiamondBuyBtnLogic) _logic;

    public FGUILoader iconLoader;
    public FGUITextField priceLb;
    public GGroup gInfo;

    public ItemDiamondBuyBtn(string subName) : base(subName)
    {
        _logic = new ItemDiamondBuyBtnLogic(subName);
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
                gInfo = (GGroup)GetChildAt(3);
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
    public static ItemDiamondBuyBtn create(string subModelName = ItemDiamondBuyBtn.KEYS.none)
    {
        string uuid = ItemDiamondBuyBtn.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemDiamondBuyBtn.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemDiamondBuyBtn;
    }

}

public partial class ItemDiamondBuyBtnLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemDiamondBuyBtn model => (ItemDiamondBuyBtn) _model;

    public ItemDiamondBuyBtnLogic(string subModelName = "none"):base("ItemDiamondBuyBtn",subModelName)
    {
    }

}