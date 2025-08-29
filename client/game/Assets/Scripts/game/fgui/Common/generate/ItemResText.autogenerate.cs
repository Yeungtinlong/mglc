/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemResText : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public const string style2 = "style2";
        public static SMap < string, string > uuidDict = new SMap<string, string>(2)
        {
            { "none", "ui://qqeb7ivjfs12o" },
            { "style2", "ui://qqeb7ivjw200oy1omk" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemResText(KEYS.none));
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.style2], () => new ItemResText(KEYS.style2));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemResTextLogic logic => (ItemResTextLogic) _logic;

    public Controller stateController;
    public ItemResBtn resBtn;
    public FGUITextField needLb;
    public FGUITextField totalLb;

    public ItemResText(string subName) : base(subName)
    {
        _logic = new ItemResTextLogic(subName);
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
                stateController = GetControllerAt(0);
                resBtn = (ItemResBtn)GetChildAt(0);
                needLb = (FGUITextField)GetChildAt(1);
                totalLb = (FGUITextField)GetChildAt(3);
            }
            else if (subName == KEYS.style2)
            {
                stateController = GetControllerAt(0);
                resBtn = (ItemResBtn)GetChildAt(0);
                needLb = (FGUITextField)GetChildAt(1);
                totalLb = (FGUITextField)GetChildAt(3);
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
    public static ItemResText create(string subModelName = ItemResText.KEYS.none)
    {
        string uuid = ItemResText.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemResText.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemResText;
    }

}

public partial class ItemResTextLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemResText model => (ItemResText) _model;

    public ItemResTextLogic(string subModelName = "none"):base("ItemResText",subModelName)
    {
    }

}