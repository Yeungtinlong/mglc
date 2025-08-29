/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemResAdd : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://4ec25sbrfawbeaaa5t" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemResAdd(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemResAddLogic logic => (ItemResAddLogic) _logic;

    public Controller stateController;
    public FGUITextField valueLb;
    public GGraph pos;
    public ItemEffectObj effectObj;

    public ItemResAdd(string subName) : base(subName)
    {
        _logic = new ItemResAddLogic(subName);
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
                valueLb = (FGUITextField)GetChildAt(2);
                pos = (GGraph)GetChildAt(4);
                effectObj = (ItemEffectObj)GetChildAt(5);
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
    public static ItemResAdd create(string subModelName = ItemResAdd.KEYS.none)
    {
        string uuid = ItemResAdd.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemResAdd.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemResAdd;
    }

}

public partial class ItemResAddLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemResAdd model => (ItemResAdd) _model;

    public ItemResAddLogic(string subModelName = "none"):base("ItemResAdd",subModelName)
    {
    }

}