/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class itemRealNameTIps : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://kb2qcfd1inw24" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new itemRealNameTIps(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public itemRealNameTIpsLogic logic => (itemRealNameTIpsLogic) _logic;

    public FGUITextField tipsLb;
    public GGroup tips;

    public itemRealNameTIps(string subName) : base(subName)
    {
        _logic = new itemRealNameTIpsLogic(subName);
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
                tipsLb = (FGUITextField)GetChildAt(1);
                tips = (GGroup)GetChildAt(2);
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
    public static itemRealNameTIps create(string subModelName = itemRealNameTIps.KEYS.none)
    {
        string uuid = itemRealNameTIps.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[itemRealNameTIps.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as itemRealNameTIps;
    }

}

public partial class itemRealNameTIpsLogic : ItemLogic
{

    /** 模块类型从定义 */
    public itemRealNameTIps model => (itemRealNameTIps) _model;

    public itemRealNameTIpsLogic(string subModelName = "none"):base("itemRealNameTIps",subModelName)
    {
    }

}