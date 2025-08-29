/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class itemDebugCtrlGroup : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://7xc6i7dlk4fx3" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new itemDebugCtrlGroup(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public itemDebugCtrlGroupLogic logic => (itemDebugCtrlGroupLogic) _logic;

    public Controller button;
    public GButton showBtn;
    public GButton hideBtn;

    public itemDebugCtrlGroup(string subName) : base(subName)
    {
        _logic = new itemDebugCtrlGroupLogic(subName);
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
                button = GetControllerAt(0);
                showBtn = (GButton)GetChildAt(0);
                hideBtn = (GButton)GetChildAt(1);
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
    public static itemDebugCtrlGroup create(string subModelName = itemDebugCtrlGroup.KEYS.none)
    {
        string uuid = itemDebugCtrlGroup.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[itemDebugCtrlGroup.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as itemDebugCtrlGroup;
    }

}

public partial class itemDebugCtrlGroupLogic : ItemLogic
{

    /** 模块类型从定义 */
    public itemDebugCtrlGroup model => (itemDebugCtrlGroup) _model;

    public itemDebugCtrlGroupLogic(string subModelName = "none"):base("itemDebugCtrlGroup",subModelName)
    {
    }

}