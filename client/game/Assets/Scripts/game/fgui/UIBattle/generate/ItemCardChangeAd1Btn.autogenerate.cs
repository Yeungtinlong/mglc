/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemCardChangeAd1Btn : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://6xofei9fobox3d" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemCardChangeAd1Btn(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemCardChangeAd1BtnLogic logic => (ItemCardChangeAd1BtnLogic) _logic;

    public FGUITextField titleLb;
    public FGUITextField leftDescLb;
    public FGUITextField descLb;

    public ItemCardChangeAd1Btn(string subName) : base(subName)
    {
        _logic = new ItemCardChangeAd1BtnLogic(subName);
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
                titleLb = (FGUITextField)GetChildAt(2);
                leftDescLb = (FGUITextField)GetChildAt(3);
                descLb = (FGUITextField)GetChildAt(4);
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
    public static ItemCardChangeAd1Btn create(string subModelName = ItemCardChangeAd1Btn.KEYS.none)
    {
        string uuid = ItemCardChangeAd1Btn.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemCardChangeAd1Btn.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemCardChangeAd1Btn;
    }

}

public partial class ItemCardChangeAd1BtnLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemCardChangeAd1Btn model => (ItemCardChangeAd1Btn) _model;

    public ItemCardChangeAd1BtnLogic(string subModelName = "none"):base("ItemCardChangeAd1Btn",subModelName)
    {
    }

}