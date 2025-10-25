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
    public Transition chapterAni;
    public Transition entryAni;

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
                chapterIconComp = (ItemMainChapterIcon)GetChildAt(0);
                rankBtn = (GButton)GetChildAt(1);
                rightFuncBtnList = (GList)GetChildAt(3);
                gRightBtn = (GGroup)GetChildAt(4);
                settingBtn = (GButton)GetChildAt(6);
                leftFuncBtnList = (GList)GetChildAt(7);
                gLeftBtn = (GGroup)GetChildAt(8);
                leftArrowBtn = (ItemMainArrow)GetChildAt(9);
                rightArrowBtn = (ItemMainArrow)GetChildAt(10);
                levelList = (GList)GetChildAt(11);
                proBgImg = (GImage)GetChildAt(12);
                proImg = (GImage)GetChildAt(13);
                rewardList = (GList)GetChildAt(14);
                gReward = (GGroup)GetChildAt(15);
                titleLb = (FGUITextField)GetChildAt(16);
                explainBtn = (GButton)GetChildAt(17);
                gTitle = (GGroup)GetChildAt(18);
                gContent = (GGroup)GetChildAt(19);
                rewardInfoComp = (ItemMainLevelRewardInfo)GetChildAt(20);
                chapterAni = GetTransitionAt(0);
                entryAni = GetTransitionAt(1);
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