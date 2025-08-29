/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemHeroInfoSkillDetail : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public const string style1 = "style1";
        public static SMap < string, string > uuidDict = new SMap<string, string>(2)
        {
            { "none", "ui://qqeb7ivjftmeeaaa9j" },
            { "style1", "ui://qqeb7ivjitz9oy1ojr" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemHeroInfoSkillDetail(KEYS.none));
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.style1], () => new ItemHeroInfoSkillDetail(KEYS.style1));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemHeroInfoSkillDetailLogic logic => (ItemHeroInfoSkillDetailLogic) _logic;

    public Controller stateController;
    public Controller indicatorController;
    public Controller tagController;
    public ItemHeroInfoSkill skillComp;
    public FGUITextField nameLb;
    public FGUITextField passiveLb;
    public FGUILoader tagLoader;
    public FGUITextField coolTimeLb;
    public FGUITextField levelLb;
    public GList skillList;

    public ItemHeroInfoSkillDetail(string subName) : base(subName)
    {
        _logic = new ItemHeroInfoSkillDetailLogic(subName);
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
                stateController = GetControllerAt(0);
                indicatorController = GetControllerAt(1);
                tagController = GetControllerAt(2);
                skillComp = (ItemHeroInfoSkill)GetChildAt(3);
                nameLb = (FGUITextField)GetChildAt(4);
                passiveLb = (FGUITextField)GetChildAt(5);
                tagLoader = (FGUILoader)GetChildAt(6);
                coolTimeLb = (FGUITextField)GetChildAt(7);
                levelLb = (FGUITextField)GetChildAt(8);
                skillList = (GList)GetChildAt(9);
            }
            else if (subName == KEYS.style1)
            {
                stateController = GetControllerAt(0);
                indicatorController = GetControllerAt(1);
                tagController = GetControllerAt(2);
                skillComp = (ItemHeroInfoSkill)GetChildAt(3);
                nameLb = (FGUITextField)GetChildAt(4);
                passiveLb = (FGUITextField)GetChildAt(5);
                tagLoader = (FGUILoader)GetChildAt(6);
                coolTimeLb = (FGUITextField)GetChildAt(7);
                levelLb = (FGUITextField)GetChildAt(8);
                skillList = (GList)GetChildAt(9);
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
    public static ItemHeroInfoSkillDetail create(string subModelName = ItemHeroInfoSkillDetail.KEYS.none)
    {
        string uuid = ItemHeroInfoSkillDetail.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemHeroInfoSkillDetail.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemHeroInfoSkillDetail;
    }

}

public partial class ItemHeroInfoSkillDetailLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemHeroInfoSkillDetail model => (ItemHeroInfoSkillDetail) _model;

    public ItemHeroInfoSkillDetailLogic(string subModelName = "none"):base("ItemHeroInfoSkillDetail",subModelName)
    {
    }

}