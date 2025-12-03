/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemSelectCardContent : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://6xofei9ftyyi1" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemSelectCardContent(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemSelectCardContentLogic logic => (ItemSelectCardContentLogic) _logic;

    public Controller refreshController;
    public FGUITextField titleLb;
    public ItemSelectCard card3Comp;
    public ItemBattleViewBtn viewBtn;
    public ItemSelectCard card2Comp;
    public ItemSelectCard card1Comp;
    public ItemCardChangeBtn refreshBtn;
    public ItemCardChangeAdBtn adAllBtn;
    public ItemCardChangeAd1Btn adRefreshBtn;

    public ItemSelectCardContent(string subName) : base(subName)
    {
        _logic = new ItemSelectCardContentLogic(subName);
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
                refreshController = GetControllerAt(0);
                titleLb = (FGUITextField)GetChildAt(1);
                card3Comp = (ItemSelectCard)GetChildAt(2);
                viewBtn = (ItemBattleViewBtn)GetChildAt(3);
                card2Comp = (ItemSelectCard)GetChildAt(4);
                card1Comp = (ItemSelectCard)GetChildAt(5);
                refreshBtn = (ItemCardChangeBtn)GetChildAt(6);
                adAllBtn = (ItemCardChangeAdBtn)GetChildAt(7);
                adRefreshBtn = (ItemCardChangeAd1Btn)GetChildAt(8);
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
    public static ItemSelectCardContent create(string subModelName = ItemSelectCardContent.KEYS.none)
    {
        string uuid = ItemSelectCardContent.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemSelectCardContent.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemSelectCardContent;
    }

}

public partial class ItemSelectCardContentLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemSelectCardContent model => (ItemSelectCardContent) _model;

    public ItemSelectCardContentLogic(string subModelName = "none"):base("ItemSelectCardContent",subModelName)
    {
    }

}