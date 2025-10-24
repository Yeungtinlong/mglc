/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemTurret : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://17jkdhz6k7ei8" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemTurret(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemTurretLogic logic => (ItemTurretLogic) _logic;

    public Controller stateController;
    public GGroup gLock;
    public FGUILoader iconLoader;
    public FGUITextField levelLb;
    public GGroup gUnlock;

    public ItemTurret(string subName) : base(subName)
    {
        _logic = new ItemTurretLogic(subName);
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
                gLock = (GGroup)GetChildAt(2);
                iconLoader = (FGUILoader)GetChildAt(4);
                levelLb = (FGUITextField)GetChildAt(5);
                gUnlock = (GGroup)GetChildAt(6);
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
    public static ItemTurret create(string subModelName = ItemTurret.KEYS.none)
    {
        string uuid = ItemTurret.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemTurret.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemTurret;
    }

}

public partial class ItemTurretLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemTurret model => (ItemTurret) _model;

    public ItemTurretLogic(string subModelName = "none"):base("ItemTurret",subModelName)
    {
    }

}