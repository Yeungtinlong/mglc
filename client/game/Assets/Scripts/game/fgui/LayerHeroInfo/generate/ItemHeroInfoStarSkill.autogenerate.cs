/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemHeroInfoStarSkill : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public const string big = "big";
        public static SMap < string, string > uuidDict = new SMap<string, string>(2)
        {
            { "none", "ui://7qs1qymqhrojoy1oke" },
            { "big", "ui://7qs1qymqhrojoy1okk" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemHeroInfoStarSkill(KEYS.none));
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.big], () => new ItemHeroInfoStarSkill(KEYS.big));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemHeroInfoStarSkillLogic logic => (ItemHeroInfoStarSkillLogic) _logic;

    public Controller stateController;
    public FGUILoader skillLoader;
    public FGUITextField levelLb;
    public FGUITextField nameLb;
    public FGUITextField tagLb;

    public ItemHeroInfoStarSkill(string subName) : base(subName)
    {
        _logic = new ItemHeroInfoStarSkillLogic(subName);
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
                skillLoader = (FGUILoader)GetChildAt(0);
                levelLb = (FGUITextField)GetChildAt(1);
                nameLb = (FGUITextField)GetChildAt(2);
                tagLb = (FGUITextField)GetChildAt(4);
            }
            else if (subName == KEYS.big)
            {
                stateController = GetControllerAt(0);
                skillLoader = (FGUILoader)GetChildAt(0);
                levelLb = (FGUITextField)GetChildAt(1);
                nameLb = (FGUITextField)GetChildAt(3);
                tagLb = (FGUITextField)GetChildAt(4);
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
    public static ItemHeroInfoStarSkill create(string subModelName = ItemHeroInfoStarSkill.KEYS.none)
    {
        string uuid = ItemHeroInfoStarSkill.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemHeroInfoStarSkill.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemHeroInfoStarSkill;
    }

}

public partial class ItemHeroInfoStarSkillLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemHeroInfoStarSkill model => (ItemHeroInfoStarSkill) _model;

    public ItemHeroInfoStarSkillLogic(string subModelName = "none"):base("ItemHeroInfoStarSkill",subModelName)
    {
    }

}