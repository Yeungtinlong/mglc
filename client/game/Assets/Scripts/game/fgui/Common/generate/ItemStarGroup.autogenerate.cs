/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemStarGroup : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public const string style1 = "style1";
        public static SMap < string, string > uuidDict = new SMap<string, string>(2)
        {
            { "style1", "ui://qqeb7ivjh6l3oy1omi" },
            { "none", "ui://qqeb7ivjpyqkoy1ome" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.style1], () => new ItemStarGroup(KEYS.style1));
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemStarGroup(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemStarGroupLogic logic => (ItemStarGroupLogic) _logic;

    public GList starList;

    public ItemStarGroup(string subName) : base(subName)
    {
        _logic = new ItemStarGroupLogic(subName);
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
            if (subName == KEYS.style1)
            {
                starList = (GList)GetChildAt(0);
            }
            else if (subName == KEYS.none)
            {
                starList = (GList)GetChildAt(0);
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
    public static ItemStarGroup create(string subModelName = ItemStarGroup.KEYS.none)
    {
        string uuid = ItemStarGroup.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemStarGroup.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemStarGroup;
    }

}

public partial class ItemStarGroupLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemStarGroup model => (ItemStarGroup) _model;

    public ItemStarGroupLogic(string subModelName = "none"):base("ItemStarGroup",subModelName)
    {
    }

}