/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemBattleSpineEffectGroup : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://7du4ub9hrn5dt" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemBattleSpineEffectGroup(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemBattleSpineEffectGroupLogic logic => (ItemBattleSpineEffectGroupLogic) _logic;

    public FGUITextField titleLb;

    public ItemBattleSpineEffectGroup(string subName) : base(subName)
    {
        _logic = new ItemBattleSpineEffectGroupLogic(subName);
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
                titleLb = (FGUITextField)GetChildAt(0);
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
    public static ItemBattleSpineEffectGroup create(string subModelName = ItemBattleSpineEffectGroup.KEYS.none)
    {
        string uuid = ItemBattleSpineEffectGroup.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemBattleSpineEffectGroup.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemBattleSpineEffectGroup;
    }

}

public partial class ItemBattleSpineEffectGroupLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemBattleSpineEffectGroup model => (ItemBattleSpineEffectGroup) _model;

    public ItemBattleSpineEffectGroupLogic(string subModelName = "none"):base("ItemBattleSpineEffectGroup",subModelName)
    {
    }

}