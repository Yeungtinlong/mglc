/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemResNewAdd : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://qqeb7ivjkcusk" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemResNewAdd(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemResNewAddLogic logic => (ItemResNewAddLogic) _logic;

    public ItemResNew resComp;
    public GButton addBtn;

    public ItemResNewAdd(string subName) : base(subName)
    {
        _logic = new ItemResNewAddLogic(subName);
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
                resComp = (ItemResNew)GetChildAt(0);
                addBtn = (GButton)GetChildAt(1);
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
    public static ItemResNewAdd create(string subModelName = ItemResNewAdd.KEYS.none)
    {
        string uuid = ItemResNewAdd.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemResNewAdd.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemResNewAdd;
    }

}

public partial class ItemResNewAddLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemResNewAdd model => (ItemResNewAdd) _model;

    public ItemResNewAddLogic(string subModelName = "none"):base("ItemResNewAdd",subModelName)
    {
    }

}