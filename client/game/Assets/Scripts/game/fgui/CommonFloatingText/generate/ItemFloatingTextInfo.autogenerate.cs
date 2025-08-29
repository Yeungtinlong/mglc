/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemFloatingTextInfo : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://d76p84j5qqr0f" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemFloatingTextInfo(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemFloatingTextInfoLogic logic => (ItemFloatingTextInfoLogic) _logic;

    public Controller stateControl;
    public Controller typeControl;
    public FGUILoader iconImg;
    public FGUITextField numLb;

    public ItemFloatingTextInfo(string subName) : base(subName)
    {
        _logic = new ItemFloatingTextInfoLogic(subName);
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
                iconImg = (FGUILoader)GetChildAt(0);
                numLb = (FGUITextField)GetChildAt(2);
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
    public static ItemFloatingTextInfo create(string subModelName = ItemFloatingTextInfo.KEYS.none)
    {
        string uuid = ItemFloatingTextInfo.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemFloatingTextInfo.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemFloatingTextInfo;
    }

}

public partial class ItemFloatingTextInfoLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemFloatingTextInfo model => (ItemFloatingTextInfo) _model;

    public ItemFloatingTextInfoLogic(string subModelName = "none"):base("ItemFloatingTextInfo",subModelName)
    {
    }

}