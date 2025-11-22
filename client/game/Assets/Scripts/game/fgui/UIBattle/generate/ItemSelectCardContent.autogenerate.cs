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
    public GGroup gTitle;
    public ItemSelectCard card1Comp;
    public ItemSelectCard card2Comp;
    public ItemSelectCard card3Comp;
    public ItemBattleViewBtn viewBtn;
    public ItemCardChangeBtn refreshBtn;
    public FGUITextField leftDescLb;
    public GGroup gRefresh;
    public ItemCardChangeAdBtn adHighRefreshBtn;
    public FGUITextField highLb;
    public GGroup gAdHighRefresh;
    public ItemCardChangeAd1Btn adRefreshBtn;
    public ItemRes1 soulComp;
    public ItemRes1 adComp;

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
                titleLb = (FGUITextField)GetChildAt(2);
                gTitle = (GGroup)GetChildAt(3);
                card1Comp = (ItemSelectCard)GetChildAt(4);
                card2Comp = (ItemSelectCard)GetChildAt(5);
                card3Comp = (ItemSelectCard)GetChildAt(6);
                viewBtn = (ItemBattleViewBtn)GetChildAt(7);
                refreshBtn = (ItemCardChangeBtn)GetChildAt(8);
                leftDescLb = (FGUITextField)GetChildAt(9);
                gRefresh = (GGroup)GetChildAt(10);
                adHighRefreshBtn = (ItemCardChangeAdBtn)GetChildAt(11);
                highLb = (FGUITextField)GetChildAt(12);
                gAdHighRefresh = (GGroup)GetChildAt(13);
                adRefreshBtn = (ItemCardChangeAd1Btn)GetChildAt(14);
                soulComp = (ItemRes1)GetChildAt(15);
                adComp = (ItemRes1)GetChildAt(16);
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