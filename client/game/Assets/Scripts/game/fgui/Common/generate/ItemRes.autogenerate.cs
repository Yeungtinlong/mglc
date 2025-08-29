/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemRes : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public const string style1 = "style1";
        public static SMap < string, string > uuidDict = new SMap<string, string>(2)
        {
            { "none", "ui://qqeb7ivjctjc2" },
            { "style1", "ui://qqeb7ivjl7sul" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemRes(KEYS.none));
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.style1], () => new ItemRes(KEYS.style1));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemResLogic logic => (ItemResLogic) _logic;

    public Controller nameController;
    public FGUILoader qualityLoader;
    public FGUILoader iconLoader;
    public GImage newIcon;
    public FGUITextField numLb;
    public FGUITextField nameLb;
    public ItemRedPoint redPoint;
    public FGUITextField levelLb;

    public ItemRes(string subName) : base(subName)
    {
        _logic = new ItemResLogic(subName);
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
                nameController = GetControllerAt(0);
                qualityLoader = (FGUILoader)GetChildAt(0);
                iconLoader = (FGUILoader)GetChildAt(1);
                newIcon = (GImage)GetChildAt(2);
                numLb = (FGUITextField)GetChildAt(3);
                nameLb = (FGUITextField)GetChildAt(4);
                redPoint = (ItemRedPoint)GetChildAt(5);
                levelLb = (FGUITextField)GetChildAt(6);
            }
            else if (subName == KEYS.style1)
            {
                nameController = GetControllerAt(0);
                qualityLoader = (FGUILoader)GetChildAt(0);
                iconLoader = (FGUILoader)GetChildAt(1);
                newIcon = (GImage)GetChildAt(2);
                numLb = (FGUITextField)GetChildAt(3);
                nameLb = (FGUITextField)GetChildAt(4);
                redPoint = (ItemRedPoint)GetChildAt(5);
                levelLb = (FGUITextField)GetChildAt(6);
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
    public static ItemRes create(string subModelName = ItemRes.KEYS.none)
    {
        string uuid = ItemRes.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemRes.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemRes;
    }

}

public partial class ItemResLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemRes model => (ItemRes) _model;

    public ItemResLogic(string subModelName = "none"):base("ItemRes",subModelName)
    {
    }

}