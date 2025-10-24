/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemAdBuyBtn : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://qqeb7ivjk7eioy1omk" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemAdBuyBtn(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemAdBuyBtnLogic logic => (ItemAdBuyBtnLogic) _logic;

    public FGUITextField priceLb;
    public GGroup gInfo;

    public ItemAdBuyBtn(string subName) : base(subName)
    {
        _logic = new ItemAdBuyBtnLogic(subName);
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
    public static ItemAdBuyBtn create(string subModelName = ItemAdBuyBtn.KEYS.none)
    {
        string uuid = ItemAdBuyBtn.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemAdBuyBtn.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemAdBuyBtn;
    }

}

public partial class ItemAdBuyBtnLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemAdBuyBtn model => (ItemAdBuyBtn) _model;

    public ItemAdBuyBtnLogic(string subModelName = "none"):base("ItemAdBuyBtn",subModelName)
    {
    }

}