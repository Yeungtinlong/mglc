/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemBattleOverMonster : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://6xofei9foexv22" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemBattleOverMonster(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemBattleOverMonsterLogic logic => (ItemBattleOverMonsterLogic) _logic;

    public FGUITextField numLb;
    public FGUILoader icon;
    public Transition t0;

    public ItemBattleOverMonster(string subName) : base(subName)
    {
        _logic = new ItemBattleOverMonsterLogic(subName);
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
                numLb = (FGUITextField)GetChildAt(2);
                icon = (FGUILoader)GetChildAt(3);
                t0 = GetTransitionAt(0);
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
    public static ItemBattleOverMonster create(string subModelName = ItemBattleOverMonster.KEYS.none)
    {
        string uuid = ItemBattleOverMonster.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemBattleOverMonster.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemBattleOverMonster;
    }

}

public partial class ItemBattleOverMonsterLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemBattleOverMonster model => (ItemBattleOverMonster) _model;

    public ItemBattleOverMonsterLogic(string subModelName = "none"):base("ItemBattleOverMonster",subModelName)
    {
    }

}