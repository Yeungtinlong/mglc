/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemBattleRoleGroup : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://7du4ub9heiyv5" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemBattleRoleGroup(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemBattleRoleGroupLogic logic => (ItemBattleRoleGroupLogic) _logic;

    public FGUITextField titleLb;

    public ItemBattleRoleGroup(string subName) : base(subName)
    {
        _logic = new ItemBattleRoleGroupLogic(subName);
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
    public static ItemBattleRoleGroup create(string subModelName = ItemBattleRoleGroup.KEYS.none)
    {
        string uuid = ItemBattleRoleGroup.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemBattleRoleGroup.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemBattleRoleGroup;
    }

}

public partial class ItemBattleRoleGroupLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemBattleRoleGroup model => (ItemBattleRoleGroup) _model;

    public ItemBattleRoleGroupLogic(string subModelName = "none"):base("ItemBattleRoleGroup",subModelName)
    {
    }

}