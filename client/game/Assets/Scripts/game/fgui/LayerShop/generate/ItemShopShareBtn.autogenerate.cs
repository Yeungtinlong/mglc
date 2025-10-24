/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemShopShareBtn : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://112n83yxkcusf" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemShopShareBtn(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemShopShareBtnLogic logic => (ItemShopShareBtnLogic) _logic;

    public FGUITextField priceLb;
    public GGroup gMid;

    public ItemShopShareBtn(string subName) : base(subName)
    {
        _logic = new ItemShopShareBtnLogic(subName);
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
    public static ItemShopShareBtn create(string subModelName = ItemShopShareBtn.KEYS.none)
    {
        string uuid = ItemShopShareBtn.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemShopShareBtn.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemShopShareBtn;
    }

}

public partial class ItemShopShareBtnLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemShopShareBtn model => (ItemShopShareBtn) _model;

    public ItemShopShareBtnLogic(string subModelName = "none"):base("ItemShopShareBtn",subModelName)
    {
    }

}