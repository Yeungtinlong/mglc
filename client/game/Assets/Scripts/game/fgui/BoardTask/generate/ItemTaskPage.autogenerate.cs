/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemTaskPage : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://374je6k7kh1lp" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemTaskPage(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemTaskPageLogic logic => (ItemTaskPageLogic) _logic;

    public GImage proImg;
    public FGUITextField expLb;
    public FGUITextField timeDescLb;
    public GList taskList;

    public ItemTaskPage(string subName) : base(subName)
    {
        _logic = new ItemTaskPageLogic(subName);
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
                proImg = (GImage)GetChildAt(2);
                expLb = (FGUITextField)GetChildAt(4);
                timeDescLb = (FGUITextField)GetChildAt(5);
                taskList = (GList)GetChildAt(6);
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
    public static ItemTaskPage create(string subModelName = ItemTaskPage.KEYS.none)
    {
        string uuid = ItemTaskPage.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemTaskPage.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemTaskPage;
    }

}

public partial class ItemTaskPageLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemTaskPage model => (ItemTaskPage) _model;

    public ItemTaskPageLogic(string subModelName = "none"):base("ItemTaskPage",subModelName)
    {
    }

}