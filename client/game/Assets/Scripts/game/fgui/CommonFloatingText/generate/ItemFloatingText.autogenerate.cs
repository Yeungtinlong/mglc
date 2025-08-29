/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemFloatingText : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://d76p84j5qqr0g" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemFloatingText(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemFloatingTextLogic logic => (ItemFloatingTextLogic) _logic;

    public Controller stateControl;
    public Controller typeControl;
    public ItemFloatingTextInfo itemTextInfo;
    public Transition floatAni;
    public Transition floatAni2;
    public Transition reset;

    public ItemFloatingText(string subName) : base(subName)
    {
        _logic = new ItemFloatingTextLogic(subName);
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
                stateControl = GetControllerAt(0);
                typeControl = GetControllerAt(1);
                itemTextInfo = (ItemFloatingTextInfo)GetChildAt(0);
                floatAni = GetTransitionAt(0);
                floatAni2 = GetTransitionAt(1);
                reset = GetTransitionAt(2);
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
    public static ItemFloatingText create(string subModelName = ItemFloatingText.KEYS.none)
    {
        string uuid = ItemFloatingText.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemFloatingText.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemFloatingText;
    }

}

public partial class ItemFloatingTextLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemFloatingText model => (ItemFloatingText) _model;

    public ItemFloatingTextLogic(string subModelName = "none"):base("ItemFloatingText",subModelName)
    {
    }

}