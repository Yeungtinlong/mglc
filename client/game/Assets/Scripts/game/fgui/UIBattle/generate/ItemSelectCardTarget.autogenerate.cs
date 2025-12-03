/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemSelectCardTarget : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://6xofei9fyx0841" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemSelectCardTarget(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemSelectCardTargetLogic logic => (ItemSelectCardTargetLogic) _logic;

    public Controller targetController;
    public FGUITextField descLb;

    public ItemSelectCardTarget(string subName) : base(subName)
    {
        _logic = new ItemSelectCardTargetLogic(subName);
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
                targetController = GetControllerAt(0);
                descLb = (FGUITextField)GetChildAt(2);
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
    public static ItemSelectCardTarget create(string subModelName = ItemSelectCardTarget.KEYS.none)
    {
        string uuid = ItemSelectCardTarget.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemSelectCardTarget.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemSelectCardTarget;
    }

}

public partial class ItemSelectCardTargetLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemSelectCardTarget model => (ItemSelectCardTarget) _model;

    public ItemSelectCardTargetLogic(string subModelName = "none"):base("ItemSelectCardTarget",subModelName)
    {
    }

}