/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemIdleResSpeed : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://avgz2o7vu93t4" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemIdleResSpeed(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemIdleResSpeedLogic logic => (ItemIdleResSpeedLogic) _logic;

    public ItemResBtn resComp;
    public FGUITextField speedLb;

    public ItemIdleResSpeed(string subName) : base(subName)
    {
        _logic = new ItemIdleResSpeedLogic(subName);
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
                resComp = (ItemResBtn)GetChildAt(1);
                speedLb = (FGUITextField)GetChildAt(2);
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
    public static ItemIdleResSpeed create(string subModelName = ItemIdleResSpeed.KEYS.none)
    {
        string uuid = ItemIdleResSpeed.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemIdleResSpeed.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemIdleResSpeed;
    }

}

public partial class ItemIdleResSpeedLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemIdleResSpeed model => (ItemIdleResSpeed) _model;

    public ItemIdleResSpeedLogic(string subModelName = "none"):base("ItemIdleResSpeed",subModelName)
    {
    }

}