/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class pageHeroInfoStar : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://7qs1qymqhrojoy1oka" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new pageHeroInfoStar(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public pageHeroInfoStarLogic logic => (pageHeroInfoStarLogic) _logic;

    public ItemHeroInfoStarLight light1;
    public ItemHeroInfoStarLight light2;
    public ItemHeroInfoStarLight light3;
    public ItemHeroInfoStarSkill skill1;
    public ItemHeroInfoStarSkill skill2;
    public ItemHeroInfoStarSkill skill3;
    public ItemHeroInfoStarSkill skill4;
    public FGUITextField tipLb;
    public FGUITextField starLb;
    public ItemStarGroup starGroup;
    public FGUITextField attrValLb;
    public FGUITextField attrUpLb;
    public GGroup attrUpGroup;
    public GImage progressBar;
    public ItemResBtn pieceBtn;
    public FGUITextField progressLb;
    public GButton upStarBtn;
    public ItemEffectObj upEffect;
    public ItemRedPoint redPoint;

    public pageHeroInfoStar(string subName) : base(subName)
    {
        _logic = new pageHeroInfoStarLogic(subName);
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
                light1 = (ItemHeroInfoStarLight)GetChildAt(2);
                light2 = (ItemHeroInfoStarLight)GetChildAt(3);
                light3 = (ItemHeroInfoStarLight)GetChildAt(4);
                skill1 = (ItemHeroInfoStarSkill)GetChildAt(5);
                skill2 = (ItemHeroInfoStarSkill)GetChildAt(6);
                skill3 = (ItemHeroInfoStarSkill)GetChildAt(7);
                skill4 = (ItemHeroInfoStarSkill)GetChildAt(8);
                tipLb = (FGUITextField)GetChildAt(10);
                starLb = (FGUITextField)GetChildAt(13);
                starGroup = (ItemStarGroup)GetChildAt(14);
                attrValLb = (FGUITextField)GetChildAt(17);
                attrUpLb = (FGUITextField)GetChildAt(18);
                attrUpGroup = (GGroup)GetChildAt(20);
                progressBar = (GImage)GetChildAt(22);
                pieceBtn = (ItemResBtn)GetChildAt(23);
                progressLb = (FGUITextField)GetChildAt(24);
                upStarBtn = (GButton)GetChildAt(25);
                upEffect = (ItemEffectObj)GetChildAt(26);
                redPoint = (ItemRedPoint)GetChildAt(27);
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
    public static pageHeroInfoStar create(string subModelName = pageHeroInfoStar.KEYS.none)
    {
        string uuid = pageHeroInfoStar.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[pageHeroInfoStar.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as pageHeroInfoStar;
    }

}

public partial class pageHeroInfoStarLogic : ItemLogic
{

    /** 模块类型从定义 */
    public pageHeroInfoStar model => (pageHeroInfoStar) _model;

    public pageHeroInfoStarLogic(string subModelName = "none"):base("pageHeroInfoStar",subModelName)
    {
    }

}