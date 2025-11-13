/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemTask : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://374je6k7kh1lo" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemTask(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemTaskLogic logic => (ItemTaskLogic) _logic;

    public Controller stateController;
    public FGUITextField expLb;
    public FGUITextField nameLb;
    public GImage proImg;
    public FGUITextField proLb;
    public FGUITextField receiveLb;
    public GButton receiveBtn;
    public GButton goBtn;

    public ItemTask(string subName) : base(subName)
    {
        _logic = new ItemTaskLogic(subName);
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
                stateController = GetControllerAt(0);
                expLb = (FGUITextField)GetChildAt(2);
                nameLb = (FGUITextField)GetChildAt(3);
                proImg = (GImage)GetChildAt(5);
                proLb = (FGUITextField)GetChildAt(6);
                receiveLb = (FGUITextField)GetChildAt(7);
                receiveBtn = (GButton)GetChildAt(8);
                goBtn = (GButton)GetChildAt(9);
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
    public static ItemTask create(string subModelName = ItemTask.KEYS.none)
    {
        string uuid = ItemTask.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemTask.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemTask;
    }

}

public partial class ItemTaskLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemTask model => (ItemTask) _model;

    public ItemTaskLogic(string subModelName = "none"):base("ItemTask",subModelName)
    {
    }

}