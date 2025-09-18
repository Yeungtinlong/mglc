/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemNavigation : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://17rozxrvrdox0" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemNavigation(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemNavigationLogic logic => (ItemNavigationLogic) _logic;

    public ItemRedPoint redPointComp;
    public Transition unselectAni;
    public Transition selectAni;
    public Transition leftShakeAni;
    public Transition rightShakeAni;

    public ItemNavigation(string subName) : base(subName)
    {
        _logic = new ItemNavigationLogic(subName);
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
                redPointComp = (ItemRedPoint)GetChildAt(3);
                unselectAni = GetTransitionAt(0);
                selectAni = GetTransitionAt(1);
                leftShakeAni = GetTransitionAt(2);
                rightShakeAni = GetTransitionAt(3);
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
    public static ItemNavigation create(string subModelName = ItemNavigation.KEYS.none)
    {
        string uuid = ItemNavigation.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemNavigation.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemNavigation;
    }

}

public partial class ItemNavigationLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemNavigation model => (ItemNavigation) _model;

    public ItemNavigationLogic(string subModelName = "none"):base("ItemNavigation",subModelName)
    {
    }

}