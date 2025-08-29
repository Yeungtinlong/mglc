/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemStar : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://qqeb7ivjtijxoy1olr" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemStar(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemStarLogic logic => (ItemStarLogic) _logic;

    public Controller starController;
    public Controller colorController;
    public ItemEffectObj starEffect1;
    public ItemEffectObj starEffect2;
    public ItemEffectObj starEffect3;
    public ItemEffectObj starEffect4;
    public ItemEffectObj starEffect5;

    public ItemStar(string subName) : base(subName)
    {
        _logic = new ItemStarLogic(subName);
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
                starController = GetControllerAt(0);
                colorController = GetControllerAt(1);
                starEffect1 = (ItemEffectObj)GetChildAt(6);
                starEffect2 = (ItemEffectObj)GetChildAt(7);
                starEffect3 = (ItemEffectObj)GetChildAt(8);
                starEffect4 = (ItemEffectObj)GetChildAt(9);
                starEffect5 = (ItemEffectObj)GetChildAt(10);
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
    public static ItemStar create(string subModelName = ItemStar.KEYS.none)
    {
        string uuid = ItemStar.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemStar.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemStar;
    }

}

public partial class ItemStarLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemStar model => (ItemStar) _model;

    public ItemStarLogic(string subModelName = "none"):base("ItemStar",subModelName)
    {
    }

}