/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class pageHeroInfoAttr : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://7qs1qymqdgpp16" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new pageHeroInfoAttr(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public pageHeroInfoAttrLogic logic => (pageHeroInfoAttrLogic) _logic;

    public ItemStarGroup starGroup;
    public ItemSpineAnim heroAnim;
    public ItemPower powerComp;
    public ItemHeroInfoAttrView attrView;
    public GButton upgradeBtn;
    public ItemRedPoint redPoint;
    public ItemHeroInfoSkillDetail skillDetailView;
    public GButton resetBtn;

    public pageHeroInfoAttr(string subName) : base(subName)
    {
        _logic = new pageHeroInfoAttrLogic(subName);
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
                starGroup = (ItemStarGroup)GetChildAt(1);
                heroAnim = (ItemSpineAnim)GetChildAt(2);
                powerComp = (ItemPower)GetChildAt(3);
                attrView = (ItemHeroInfoAttrView)GetChildAt(4);
                upgradeBtn = (GButton)GetChildAt(5);
                redPoint = (ItemRedPoint)GetChildAt(6);
                skillDetailView = (ItemHeroInfoSkillDetail)GetChildAt(7);
                resetBtn = (GButton)GetChildAt(8);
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
    public static pageHeroInfoAttr create(string subModelName = pageHeroInfoAttr.KEYS.none)
    {
        string uuid = pageHeroInfoAttr.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[pageHeroInfoAttr.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as pageHeroInfoAttr;
    }

}

public partial class pageHeroInfoAttrLogic : ItemLogic
{

    /** 模块类型从定义 */
    public pageHeroInfoAttr model => (pageHeroInfoAttr) _model;

    public pageHeroInfoAttrLogic(string subModelName = "none"):base("pageHeroInfoAttr",subModelName)
    {
    }

}