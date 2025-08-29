/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemBattleRoleInfo : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://7du4ub9hp6y0r" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemBattleRoleInfo(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemBattleRoleInfoLogic logic => (ItemBattleRoleInfoLogic) _logic;

    public Controller typeControl;
    public Controller roleControl;
    public ItemRoleAni roleAni;
    public ItemBattleBloodPro bloodPro;
    public ItemBattleRoleSkill roleSkill;

    public ItemBattleRoleInfo(string subName) : base(subName)
    {
        _logic = new ItemBattleRoleInfoLogic(subName);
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
                roleAni = (ItemRoleAni)GetChildAt(0);
                bloodPro = (ItemBattleBloodPro)GetChildAt(1);
                roleSkill = (ItemBattleRoleSkill)GetChildAt(2);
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
    public static ItemBattleRoleInfo create(string subModelName = ItemBattleRoleInfo.KEYS.none)
    {
        string uuid = ItemBattleRoleInfo.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemBattleRoleInfo.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemBattleRoleInfo;
    }

}

public partial class ItemBattleRoleInfoLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemBattleRoleInfo model => (ItemBattleRoleInfo) _model;

    public ItemBattleRoleInfoLogic(string subModelName = "none"):base("ItemBattleRoleInfo",subModelName)
    {
    }

}