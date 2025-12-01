/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemCardChangeBtn : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://6xofei9ftyyi7" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemCardChangeBtn(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemCardChangeBtnLogic logic => (ItemCardChangeBtnLogic) _logic;

    public FGUITextField titleLb;
    public FGUITextField leftDescLb;

    public ItemCardChangeBtn(string subName) : base(subName)
    {
        _logic = new ItemCardChangeBtnLogic(subName);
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
                leftDescLb = (FGUITextField)GetChildAt(2);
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
    public static ItemCardChangeBtn create(string subModelName = ItemCardChangeBtn.KEYS.none)
    {
        string uuid = ItemCardChangeBtn.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemCardChangeBtn.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemCardChangeBtn;
    }

}

public partial class ItemCardChangeBtnLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemCardChangeBtn model => (ItemCardChangeBtn) _model;

    public ItemCardChangeBtnLogic(string subModelName = "none"):base("ItemCardChangeBtn",subModelName)
    {
    }

}