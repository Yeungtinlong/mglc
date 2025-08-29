/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemHero : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://qqeb7ivjqegmeaaa96" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemHero(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemHeroLogic logic => (ItemHeroLogic) _logic;

    public Controller campController;
    public FGUILoader qualityLoader;
    public GImage newIcon;
    public FGUILoader heroLoader;
    public FGUILoader bodyLoader;
    public FGUITextField levelLb;
    public FGUILoader campLoader;
    public FGUITextField stateLb;
    public GGroup stateGroup;
    public ItemStarGroup starGroup;
    public FGUITextField nameLb;
    public ItemRedPoint redPoint;

    public ItemHero(string subName) : base(subName)
    {
        _logic = new ItemHeroLogic(subName);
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
                campController = GetControllerAt(0);
                qualityLoader = (FGUILoader)GetChildAt(0);
                newIcon = (GImage)GetChildAt(1);
                heroLoader = (FGUILoader)GetChildAt(2);
                bodyLoader = (FGUILoader)GetChildAt(3);
                levelLb = (FGUITextField)GetChildAt(4);
                campLoader = (FGUILoader)GetChildAt(5);
                stateLb = (FGUITextField)GetChildAt(7);
                stateGroup = (GGroup)GetChildAt(8);
                starGroup = (ItemStarGroup)GetChildAt(9);
                nameLb = (FGUITextField)GetChildAt(10);
                redPoint = (ItemRedPoint)GetChildAt(11);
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
    public static ItemHero create(string subModelName = ItemHero.KEYS.none)
    {
        string uuid = ItemHero.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemHero.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemHero;
    }

}

public partial class ItemHeroLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemHero model => (ItemHero) _model;

    public ItemHeroLogic(string subModelName = "none"):base("ItemHero",subModelName)
    {
    }

}