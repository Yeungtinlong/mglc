/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemBattleRole : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://7du4ub9hffsu1" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemBattleRole(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemBattleRoleLogic logic => (ItemBattleRoleLogic) _logic;

    public Controller typeControl;
    public Controller roleControl;
    public ItemBattleRoleInfo roleInfo;

    public ItemBattleRole(string subName) : base(subName)
    {
        _logic = new ItemBattleRoleLogic(subName);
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
                typeControl = GetControllerAt(0);
                roleControl = GetControllerAt(1);
                roleInfo = (ItemBattleRoleInfo)GetChildAt(0);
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
    public static ItemBattleRole create(string subModelName = ItemBattleRole.KEYS.none)
    {
        string uuid = ItemBattleRole.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemBattleRole.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemBattleRole;
    }

}

public partial class ItemBattleRoleLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemBattleRole model => (ItemBattleRole) _model;

    public ItemBattleRoleLogic(string subModelName = "none"):base("ItemBattleRole",subModelName)
    {
    }

}