/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemBattleRoleSkill : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://7du4ub9hp6y0q" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemBattleRoleSkill(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemBattleRoleSkillLogic logic => (ItemBattleRoleSkillLogic) _logic;

    public Controller bgControl;
    public ItemEffectObj itemEffect;
    public FGUILoader skillLoader;
    public FGUITextField skillNameLb;
    public Transition showAni;

    public ItemBattleRoleSkill(string subName) : base(subName)
    {
        _logic = new ItemBattleRoleSkillLogic(subName);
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
                bgControl = GetControllerAt(0);
                itemEffect = (ItemEffectObj)GetChildAt(1);
                skillLoader = (FGUILoader)GetChildAt(2);
                skillNameLb = (FGUITextField)GetChildAt(3);
                showAni = GetTransitionAt(0);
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
    public static ItemBattleRoleSkill create(string subModelName = ItemBattleRoleSkill.KEYS.none)
    {
        string uuid = ItemBattleRoleSkill.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemBattleRoleSkill.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemBattleRoleSkill;
    }

}

public partial class ItemBattleRoleSkillLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemBattleRoleSkill model => (ItemBattleRoleSkill) _model;

    public ItemBattleRoleSkillLogic(string subModelName = "none"):base("ItemBattleRoleSkill",subModelName)
    {
    }

}