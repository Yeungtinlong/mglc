/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemBattleRoleShowSkill : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://7du4ub9hpkua1h" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemBattleRoleShowSkill(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemBattleRoleShowSkillLogic logic => (ItemBattleRoleShowSkillLogic) _logic;

    public FGUILoader qualityLoader;
    public FGUILoader iconLoader;
    public GImage mask;
    public FGUITextField cdLb;
    public FGUILoader skillLoader;
    public ItemEffectObj effectObj;
    public Transition play;

    public ItemBattleRoleShowSkill(string subName) : base(subName)
    {
        _logic = new ItemBattleRoleShowSkillLogic(subName);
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
                qualityLoader = (FGUILoader)GetChildAt(0);
                iconLoader = (FGUILoader)GetChildAt(1);
                mask = (GImage)GetChildAt(2);
                cdLb = (FGUITextField)GetChildAt(4);
                skillLoader = (FGUILoader)GetChildAt(5);
                effectObj = (ItemEffectObj)GetChildAt(6);
                play = GetTransitionAt(0);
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
    public static ItemBattleRoleShowSkill create(string subModelName = ItemBattleRoleShowSkill.KEYS.none)
    {
        string uuid = ItemBattleRoleShowSkill.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemBattleRoleShowSkill.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemBattleRoleShowSkill;
    }

}

public partial class ItemBattleRoleShowSkillLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemBattleRoleShowSkill model => (ItemBattleRoleShowSkill) _model;

    public ItemBattleRoleShowSkillLogic(string subModelName = "none"):base("ItemBattleRoleShowSkill",subModelName)
    {
    }

}