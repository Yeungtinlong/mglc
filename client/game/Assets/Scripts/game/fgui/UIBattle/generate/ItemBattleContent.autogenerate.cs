/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemBattleContent : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://6xofei9fnej21e" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemBattleContent(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemBattleContentLogic logic => (ItemBattleContentLogic) _logic;

    public GButton pauseBtn;
    public ItemRes1 soulComp;
    public ItemRes1 adComp;
    public GList monsterList;
    public GList turretList;
    public ItemBattleStation stationComp;
    public GImage monsterProImg;
    public FGUITextField monsterNumLb;
    public GComponent star1Comp;
    public GComponent star2Comp;
    public GComponent star3Comp;
    public GGroup gMonster;
    public GButton autoBtn;
    public GList skillList;
    public GGroup gBottomLeft;
    public GButton monsterBtn;
    public GButton statBtn;
    public GButton speedBtn;
    public GGroup gBottomRight;
    public ItemBattleExp expComp;
    public GGroup gBottom;
    public ItemBattleStat statComp;
    public ItemBattleWarn warnComp;
    public GGraph warnPosGra;
    public ItemSelectCardContent cardComp;
    public ItemBattleInfo infoComp;

    public ItemBattleContent(string subName) : base(subName)
    {
        _logic = new ItemBattleContentLogic(subName);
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
                pauseBtn = (GButton)GetChildAt(0);
                soulComp = (ItemRes1)GetChildAt(1);
                adComp = (ItemRes1)GetChildAt(2);
                monsterList = (GList)GetChildAt(3);
                turretList = (GList)GetChildAt(4);
                stationComp = (ItemBattleStation)GetChildAt(5);
                monsterProImg = (GImage)GetChildAt(7);
                monsterNumLb = (FGUITextField)GetChildAt(9);
                star1Comp = (GComponent)GetChildAt(10);
                star2Comp = (GComponent)GetChildAt(11);
                star3Comp = (GComponent)GetChildAt(12);
                gMonster = (GGroup)GetChildAt(13);
                autoBtn = (GButton)GetChildAt(14);
                skillList = (GList)GetChildAt(15);
                gBottomLeft = (GGroup)GetChildAt(16);
                monsterBtn = (GButton)GetChildAt(17);
                statBtn = (GButton)GetChildAt(18);
                speedBtn = (GButton)GetChildAt(19);
                gBottomRight = (GGroup)GetChildAt(20);
                expComp = (ItemBattleExp)GetChildAt(21);
                gBottom = (GGroup)GetChildAt(22);
                statComp = (ItemBattleStat)GetChildAt(23);
                warnComp = (ItemBattleWarn)GetChildAt(24);
                warnPosGra = (GGraph)GetChildAt(25);
                cardComp = (ItemSelectCardContent)GetChildAt(26);
                infoComp = (ItemBattleInfo)GetChildAt(27);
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
    public static ItemBattleContent create(string subModelName = ItemBattleContent.KEYS.none)
    {
        string uuid = ItemBattleContent.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemBattleContent.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemBattleContent;
    }

}

public partial class ItemBattleContentLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemBattleContent model => (ItemBattleContent) _model;

    public ItemBattleContentLogic(string subModelName = "none"):base("ItemBattleContent",subModelName)
    {
    }

}