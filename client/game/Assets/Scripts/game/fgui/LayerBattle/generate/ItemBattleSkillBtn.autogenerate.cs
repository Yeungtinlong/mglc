/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemBattleSkillBtn : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://7du4ub9hd7g9c" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemBattleSkillBtn(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemBattleSkillBtnLogic logic => (ItemBattleSkillBtnLogic) _logic;

    public FGUILoader skillLoader;
    public FGUILoader skillLoaderPro;
    public FGUITextField timeLb;
    public FGUITextField levelLb;
    public ItemEffectObj itemEffectComp;
    public ItemEffectObj skillEffect;
    public Transition scaleAni;

    public ItemBattleSkillBtn(string subName) : base(subName)
    {
        _logic = new ItemBattleSkillBtnLogic(subName);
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
                skillLoader = (FGUILoader)GetChildAt(0);
                skillLoaderPro = (FGUILoader)GetChildAt(1);
                timeLb = (FGUITextField)GetChildAt(2);
                levelLb = (FGUITextField)GetChildAt(3);
                itemEffectComp = (ItemEffectObj)GetChildAt(4);
                skillEffect = (ItemEffectObj)GetChildAt(5);
                scaleAni = GetTransitionAt(0);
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
    public static ItemBattleSkillBtn create(string subModelName = ItemBattleSkillBtn.KEYS.none)
    {
        string uuid = ItemBattleSkillBtn.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemBattleSkillBtn.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemBattleSkillBtn;
    }

}

public partial class ItemBattleSkillBtnLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemBattleSkillBtn model => (ItemBattleSkillBtn) _model;

    public ItemBattleSkillBtnLogic(string subModelName = "none"):base("ItemBattleSkillBtn",subModelName)
    {
    }

}