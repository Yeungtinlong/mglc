/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemHeroInfoSkillText : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://qqeb7ivjftmeeaaa9k" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemHeroInfoSkillText(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemHeroInfoSkillTextLogic logic => (ItemHeroInfoSkillTextLogic) _logic;

    public Controller stateController;
    public FGUITextField desc;
    public FGUITextField unlockLb;
    public ItemStarGroup starGroup;

    public ItemHeroInfoSkillText(string subName) : base(subName)
    {
        _logic = new ItemHeroInfoSkillTextLogic(subName);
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
                desc = (FGUITextField)GetChildAt(0);
                unlockLb = (FGUITextField)GetChildAt(1);
                starGroup = (ItemStarGroup)GetChildAt(3);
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
    public static ItemHeroInfoSkillText create(string subModelName = ItemHeroInfoSkillText.KEYS.none)
    {
        string uuid = ItemHeroInfoSkillText.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemHeroInfoSkillText.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemHeroInfoSkillText;
    }

}

public partial class ItemHeroInfoSkillTextLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemHeroInfoSkillText model => (ItemHeroInfoSkillText) _model;

    public ItemHeroInfoSkillTextLogic(string subModelName = "none"):base("ItemHeroInfoSkillText",subModelName)
    {
    }

}