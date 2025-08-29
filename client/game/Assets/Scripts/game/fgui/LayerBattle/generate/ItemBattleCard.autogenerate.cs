/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemBattleCard : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://7du4ub9hjms015" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemBattleCard(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemBattleCardLogic logic => (ItemBattleCardLogic) _logic;

    public GList cardList;
    public ItemBattleCardDetail detailComp;
    public GComponent maskComp;

    public ItemBattleCard(string subName) : base(subName)
    {
        _logic = new ItemBattleCardLogic(subName);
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
                cardList = (GList)GetChildAt(1);
                detailComp = (ItemBattleCardDetail)GetChildAt(2);
                maskComp = (GComponent)GetChildAt(3);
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
    public static ItemBattleCard create(string subModelName = ItemBattleCard.KEYS.none)
    {
        string uuid = ItemBattleCard.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemBattleCard.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemBattleCard;
    }

}

public partial class ItemBattleCardLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemBattleCard model => (ItemBattleCard) _model;

    public ItemBattleCardLogic(string subModelName = "none"):base("ItemBattleCard",subModelName)
    {
    }

}