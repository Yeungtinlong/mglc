/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemBattleDamageRank : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://6xofei9fkerua" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemBattleDamageRank(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemBattleDamageRankLogic logic => (ItemBattleDamageRankLogic) _logic;

    public Controller rankController;
    public FGUITextField nameLb;
    public GImage proImg;
    public FGUILoader iconLoader;
    public FGUITextField val1Lb;
    public FGUITextField val2Lb;

    public ItemBattleDamageRank(string subName) : base(subName)
    {
        _logic = new ItemBattleDamageRankLogic(subName);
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
                rankController = GetControllerAt(0);
                nameLb = (FGUITextField)GetChildAt(4);
                proImg = (GImage)GetChildAt(6);
                iconLoader = (FGUILoader)GetChildAt(8);
                val1Lb = (FGUITextField)GetChildAt(10);
                val2Lb = (FGUITextField)GetChildAt(11);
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
    public static ItemBattleDamageRank create(string subModelName = ItemBattleDamageRank.KEYS.none)
    {
        string uuid = ItemBattleDamageRank.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemBattleDamageRank.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemBattleDamageRank;
    }

}

public partial class ItemBattleDamageRankLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemBattleDamageRank model => (ItemBattleDamageRank) _model;

    public ItemBattleDamageRankLogic(string subModelName = "none"):base("ItemBattleDamageRank",subModelName)
    {
    }

}