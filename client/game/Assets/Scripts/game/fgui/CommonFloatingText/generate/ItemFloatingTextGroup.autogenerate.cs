/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemFloatingTextGroup : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://d76p84j5mp7zeaaaaq" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemFloatingTextGroup(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemFloatingTextGroupLogic logic => (ItemFloatingTextGroupLogic) _logic;

    public GGraph zhanwei;

    public ItemFloatingTextGroup(string subName) : base(subName)
    {
        _logic = new ItemFloatingTextGroupLogic(subName);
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
                zhanwei = (GGraph)GetChildAt(0);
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
    public static ItemFloatingTextGroup create(string subModelName = ItemFloatingTextGroup.KEYS.none)
    {
        string uuid = ItemFloatingTextGroup.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemFloatingTextGroup.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemFloatingTextGroup;
    }

}

public partial class ItemFloatingTextGroupLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemFloatingTextGroup model => (ItemFloatingTextGroup) _model;

    public ItemFloatingTextGroupLogic(string subModelName = "none"):base("ItemFloatingTextGroup",subModelName)
    {
    }

}