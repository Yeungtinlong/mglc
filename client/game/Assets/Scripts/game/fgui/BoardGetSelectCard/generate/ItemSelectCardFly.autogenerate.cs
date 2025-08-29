/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemSelectCardFly : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://rq5k5d65bb9e5" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemSelectCardFly(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemSelectCardFlyLogic logic => (ItemSelectCardFlyLogic) _logic;

    public FGUILoader iconLoader;
    public GList starList;
    public ItemEffectObj itemEffectComp;

    public ItemSelectCardFly(string subName) : base(subName)
    {
        _logic = new ItemSelectCardFlyLogic(subName);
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
                iconLoader = (FGUILoader)GetChildAt(0);
                starList = (GList)GetChildAt(1);
                itemEffectComp = (ItemEffectObj)GetChildAt(2);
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
    public static ItemSelectCardFly create(string subModelName = ItemSelectCardFly.KEYS.none)
    {
        string uuid = ItemSelectCardFly.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemSelectCardFly.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemSelectCardFly;
    }

}

public partial class ItemSelectCardFlyLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemSelectCardFly model => (ItemSelectCardFly) _model;

    public ItemSelectCardFlyLogic(string subModelName = "none"):base("ItemSelectCardFly",subModelName)
    {
    }

}