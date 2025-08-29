/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemBattleBloodPro : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://7du4ub9hp6y0o" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemBattleBloodPro(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemBattleBloodProLogic logic => (ItemBattleBloodProLogic) _logic;

    public Controller typeControl;
    public Controller roleControl;
    public Controller shieldControl;
    public GImage cdImg;
    public GImage hpImg;
    public FGUILoader hpLoader;
    public FGUILoader frameLoader;
    public GImage shieldImg;

    public ItemBattleBloodPro(string subName) : base(subName)
    {
        _logic = new ItemBattleBloodProLogic(subName);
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
                typeControl = GetControllerAt(0);
                roleControl = GetControllerAt(1);
                shieldControl = GetControllerAt(2);
                cdImg = (GImage)GetChildAt(1);
                hpImg = (GImage)GetChildAt(2);
                hpLoader = (FGUILoader)GetChildAt(3);
                frameLoader = (FGUILoader)GetChildAt(4);
                shieldImg = (GImage)GetChildAt(5);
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
    public static ItemBattleBloodPro create(string subModelName = ItemBattleBloodPro.KEYS.none)
    {
        string uuid = ItemBattleBloodPro.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemBattleBloodPro.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemBattleBloodPro;
    }

}

public partial class ItemBattleBloodProLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemBattleBloodPro model => (ItemBattleBloodPro) _model;

    public ItemBattleBloodProLogic(string subModelName = "none"):base("ItemBattleBloodPro",subModelName)
    {
    }

}