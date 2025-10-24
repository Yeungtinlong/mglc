/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemResNew : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public const string style1 = "style1";
        public static SMap < string, string > uuidDict = new SMap<string, string>(2)
        {
            { "style1", "ui://qqeb7ivjkcusl" },
            { "none", "ui://qqeb7ivjkcusoy1omj" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.style1], () => new ItemResNew(KEYS.style1));
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemResNew(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemResNewLogic logic => (ItemResNewLogic) _logic;

    public FGUILoader iconLoader;
    public FGUITextField numLb;

    public ItemResNew(string subName) : base(subName)
    {
        _logic = new ItemResNewLogic(subName);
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
            if (subName == KEYS.style1)
            {
                iconLoader = (FGUILoader)GetChildAt(1);
                numLb = (FGUITextField)GetChildAt(2);
            }
            else if (subName == KEYS.none)
            {
                iconLoader = (FGUILoader)GetChildAt(1);
                numLb = (FGUITextField)GetChildAt(2);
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
    public static ItemResNew create(string subModelName = ItemResNew.KEYS.none)
    {
        string uuid = ItemResNew.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemResNew.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemResNew;
    }

}

public partial class ItemResNewLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemResNew model => (ItemResNew) _model;

    public ItemResNewLogic(string subModelName = "none"):base("ItemResNew",subModelName)
    {
    }

}