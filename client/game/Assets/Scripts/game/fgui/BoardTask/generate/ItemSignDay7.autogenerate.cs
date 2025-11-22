/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemSignDay7 : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://374je6k7oboxq" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemSignDay7(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemSignDay7Logic logic => (ItemSignDay7Logic) _logic;

    public FGUITextField dayLb;
    public GList rewardList;

    public ItemSignDay7(string subName) : base(subName)
    {
        _logic = new ItemSignDay7Logic(subName);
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
                dayLb = (FGUITextField)GetChildAt(1);
                rewardList = (GList)GetChildAt(2);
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
    public static ItemSignDay7 create(string subModelName = ItemSignDay7.KEYS.none)
    {
        string uuid = ItemSignDay7.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemSignDay7.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemSignDay7;
    }

}

public partial class ItemSignDay7Logic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemSignDay7 model => (ItemSignDay7) _model;

    public ItemSignDay7Logic(string subModelName = "none"):base("ItemSignDay7",subModelName)
    {
    }

}