/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemHeroInfoSkill : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://qqeb7ivjfs12m" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemHeroInfoSkill(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemHeroInfoSkillLogic logic => (ItemHeroInfoSkillLogic) _logic;

    public Controller stateController;
    public FGUILoader skillLoader;
    public FGUITextField levelLb;
    public FGUITextField nameLb;

    public ItemHeroInfoSkill(string subName) : base(subName)
    {
        _logic = new ItemHeroInfoSkillLogic(subName);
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
    public static ItemHeroInfoSkill create(string subModelName = ItemHeroInfoSkill.KEYS.none)
    {
        string uuid = ItemHeroInfoSkill.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemHeroInfoSkill.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemHeroInfoSkill;
    }

}

public partial class ItemHeroInfoSkillLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemHeroInfoSkill model => (ItemHeroInfoSkill) _model;

    public ItemHeroInfoSkillLogic(string subModelName = "none"):base("ItemHeroInfoSkill",subModelName)
    {
    }

}