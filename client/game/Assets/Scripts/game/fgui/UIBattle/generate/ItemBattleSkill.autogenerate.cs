/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemBattleSkill : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://6xofei9fupue2" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemBattleSkill(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemBattleSkillLogic logic => (ItemBattleSkillLogic) _logic;

    public FGUILoader iconLoader;
    public GGraph bgImg;
    public GGraph proImg;

    public ItemBattleSkill(string subName) : base(subName)
    {
        _logic = new ItemBattleSkillLogic(subName);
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
                iconLoader = (FGUILoader)GetChildAt(0);
                bgImg = (GGraph)GetChildAt(1);
                proImg = (GGraph)GetChildAt(2);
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
    public static ItemBattleSkill create(string subModelName = ItemBattleSkill.KEYS.none)
    {
        string uuid = ItemBattleSkill.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemBattleSkill.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemBattleSkill;
    }

}

public partial class ItemBattleSkillLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemBattleSkill model => (ItemBattleSkill) _model;

    public ItemBattleSkillLogic(string subModelName = "none"):base("ItemBattleSkill",subModelName)
    {
    }

}