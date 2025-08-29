/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemBattleCardDetail : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://7du4ub9hmath14" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemBattleCardDetail(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemBattleCardDetailLogic logic => (ItemBattleCardDetailLogic) _logic;

    public FGUITextField nameLb;
    public FGUITextField levelLb;
    public FGUILoader iconLoader;
    public GList starList;
    public FGUITextField desLb;

    public ItemBattleCardDetail(string subName) : base(subName)
    {
        _logic = new ItemBattleCardDetailLogic(subName);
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
                nameLb = (FGUITextField)GetChildAt(2);
                levelLb = (FGUITextField)GetChildAt(3);
                iconLoader = (FGUILoader)GetChildAt(4);
                starList = (GList)GetChildAt(5);
                desLb = (FGUITextField)GetChildAt(6);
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
    public static ItemBattleCardDetail create(string subModelName = ItemBattleCardDetail.KEYS.none)
    {
        string uuid = ItemBattleCardDetail.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemBattleCardDetail.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemBattleCardDetail;
    }

}

public partial class ItemBattleCardDetailLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemBattleCardDetail model => (ItemBattleCardDetail) _model;

    public ItemBattleCardDetailLogic(string subModelName = "none"):base("ItemBattleCardDetail",subModelName)
    {
    }

}