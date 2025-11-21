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

    public ItemResNewAdd diamondComp;
    public ItemResNewAdd goldComp;
    public ItemResNew adComp;
    public GGroup gResTop1;
    public ItemResEnergyAdd energyComp;
    public ItemResNew starComp;
    public GGroup gResTop2;
    public GGroup gTop;
    public ItemMainChapterIcon chapterIconComp;
    public GButton rankBtn;
    public GList rightFuncBtnList;
    public GGroup gRightBtn;
    public GButton settingBtn;
    public GList leftFuncBtnList;
    public GGroup gLeftBtn;
    public ItemMainArrow leftArrowBtn;
    public ItemMainArrow rightArrowBtn;
    public GList levelList;
    public GImage proBgImg;
    public GImage proImg;
    public GList rewardList;
    public GGroup gReward;
    public FGUITextField titleLb;
    public GButton explainBtn;
    public GGroup gTitle;
    public GGroup gContent;
    public ItemMainLevelRewardInfo rewardInfoComp;
    public ItemMainGoBtn goBtn;
    public ItemMainGoNewChapterBtn goChapterBtn;
    public GGroup gBottom;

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
                diamondComp = (ItemResNewAdd)GetChildAt(0);
                goldComp = (ItemResNewAdd)GetChildAt(1);
                adComp = (ItemResNew)GetChildAt(2);
                gResTop1 = (GGroup)GetChildAt(3);
                energyComp = (ItemResEnergyAdd)GetChildAt(4);
                starComp = (ItemResNew)GetChildAt(5);
                gResTop2 = (GGroup)GetChildAt(6);
                gTop = (GGroup)GetChildAt(7);
                chapterIconComp = (ItemMainChapterIcon)GetChildAt(8);
                rankBtn = (GButton)GetChildAt(9);
                rightFuncBtnList = (GList)GetChildAt(11);
                gRightBtn = (GGroup)GetChildAt(12);
                settingBtn = (GButton)GetChildAt(14);
                leftFuncBtnList = (GList)GetChildAt(15);
                gLeftBtn = (GGroup)GetChildAt(16);
                leftArrowBtn = (ItemMainArrow)GetChildAt(17);
                rightArrowBtn = (ItemMainArrow)GetChildAt(18);
                levelList = (GList)GetChildAt(19);
                proBgImg = (GImage)GetChildAt(20);
                proImg = (GImage)GetChildAt(21);
                rewardList = (GList)GetChildAt(22);
                gReward = (GGroup)GetChildAt(23);
                titleLb = (FGUITextField)GetChildAt(24);
                explainBtn = (GButton)GetChildAt(25);
                gTitle = (GGroup)GetChildAt(26);
                gContent = (GGroup)GetChildAt(27);
                rewardInfoComp = (ItemMainLevelRewardInfo)GetChildAt(28);
                goBtn = (ItemMainGoBtn)GetChildAt(29);
                goChapterBtn = (ItemMainGoNewChapterBtn)GetChildAt(30);
                gBottom = (GGroup)GetChildAt(31);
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