/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemBattlefail : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://rv6koeyuf2pg8" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemBattlefail(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemBattlefailLogic logic => (ItemBattlefailLogic) _logic;

    public Controller typeControl;
    public FGUITextField proLb;

    public ItemBattlefail(string subName) : base(subName)
    {
        _logic = new ItemBattlefailLogic(subName);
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
                proLb = (FGUITextField)GetChildAt(3);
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
    public static ItemBattlefail create(string subModelName = ItemBattlefail.KEYS.none)
    {
        string uuid = ItemBattlefail.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemBattlefail.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemBattlefail;
    }

}

public partial class ItemBattlefailLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemBattlefail model => (ItemBattlefail) _model;

    public ItemBattlefailLogic(string subModelName = "none"):base("ItemBattlefail",subModelName)
    {
    }

}