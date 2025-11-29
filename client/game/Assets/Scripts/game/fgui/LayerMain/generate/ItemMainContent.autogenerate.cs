/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemMainContent : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://jnq181g9rdoxn" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemMainContent(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemMainContentLogic logic => (ItemMainContentLogic) _logic;

    public ItemHead headComp;
    public ItemPower powerComp;
    public ItemResNewAdd diamondComp;
    public ItemResNewAdd goldComp;
    public ItemResEnergyAdd energyComp;
    public GImage proBgImg;
    public GImage proImg;
    public GList rewardList;
    public GGroup gReward;
    public ItemMainArrow leftArrowBtn;
    public ItemMainArrow rightArrowBtn;
    public GList levelList;
    public FGUITextField titleLb;
    public GButton explainBtn;
    public GGroup gTitle;
    public ItemMainLevelRewardInfo rewardInfoComp;
    public ItemMainGo goComp;
    public ItemFuncBtn yxqBtn;
    public ItemFuncBtn yqyxBtn;
    public ItemFuncBtn rankBtn;
    public GGroup gFuncBtnTop;
    public ItemFuncBtn rcBtn;
    public ItemFuncBtn zbsBtn;
    public ItemFuncBtn czhlBtn;
    public GGroup gFuncBtnRight;
    public FGUITextField starNumLb;
    public GGroup gStar;

    public ItemMainContent(string subName) : base(subName)
    {
        _logic = new ItemMainContentLogic(subName);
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
                headComp = (ItemHead)GetChildAt(2);
                powerComp = (ItemPower)GetChildAt(3);
                diamondComp = (ItemResNewAdd)GetChildAt(4);
                goldComp = (ItemResNewAdd)GetChildAt(5);
                energyComp = (ItemResEnergyAdd)GetChildAt(6);
                proBgImg = (GImage)GetChildAt(7);
                proImg = (GImage)GetChildAt(8);
                rewardList = (GList)GetChildAt(9);
                gReward = (GGroup)GetChildAt(10);
                leftArrowBtn = (ItemMainArrow)GetChildAt(11);
                rightArrowBtn = (ItemMainArrow)GetChildAt(12);
                levelList = (GList)GetChildAt(13);
                titleLb = (FGUITextField)GetChildAt(14);
                explainBtn = (GButton)GetChildAt(15);
                gTitle = (GGroup)GetChildAt(16);
                rewardInfoComp = (ItemMainLevelRewardInfo)GetChildAt(17);
                goComp = (ItemMainGo)GetChildAt(18);
                yxqBtn = (ItemFuncBtn)GetChildAt(19);
                yqyxBtn = (ItemFuncBtn)GetChildAt(20);
                rankBtn = (ItemFuncBtn)GetChildAt(21);
                gFuncBtnTop = (GGroup)GetChildAt(22);
                rcBtn = (ItemFuncBtn)GetChildAt(23);
                zbsBtn = (ItemFuncBtn)GetChildAt(24);
                czhlBtn = (ItemFuncBtn)GetChildAt(25);
                gFuncBtnRight = (GGroup)GetChildAt(26);
                starNumLb = (FGUITextField)GetChildAt(28);
                gStar = (GGroup)GetChildAt(29);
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
    public static ItemMainContent create(string subModelName = ItemMainContent.KEYS.none)
    {
        string uuid = ItemMainContent.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemMainContent.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemMainContent;
    }

}

public partial class ItemMainContentLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemMainContent model => (ItemMainContent) _model;

    public ItemMainContentLogic(string subModelName = "none"):base("ItemMainContent",subModelName)
    {
    }

}