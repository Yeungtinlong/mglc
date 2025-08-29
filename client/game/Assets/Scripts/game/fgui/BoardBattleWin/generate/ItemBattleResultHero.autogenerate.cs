/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemBattleResultHero : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://redvs1r9hee66" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemBattleResultHero(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemBattleResultHeroLogic logic => (ItemBattleResultHeroLogic) _logic;

    public ItemHero heroComp;
    public ItemEffectObj effectObj;

    public ItemBattleResultHero(string subName) : base(subName)
    {
        _logic = new ItemBattleResultHeroLogic(subName);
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
                heroComp = (ItemHero)GetChildAt(0);
                effectObj = (ItemEffectObj)GetChildAt(1);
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
    public static ItemBattleResultHero create(string subModelName = ItemBattleResultHero.KEYS.none)
    {
        string uuid = ItemBattleResultHero.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemBattleResultHero.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemBattleResultHero;
    }

}

public partial class ItemBattleResultHeroLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemBattleResultHero model => (ItemBattleResultHero) _model;

    public ItemBattleResultHeroLogic(string subModelName = "none"):base("ItemBattleResultHero",subModelName)
    {
    }

}