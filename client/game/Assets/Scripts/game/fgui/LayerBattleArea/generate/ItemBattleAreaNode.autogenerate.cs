/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemBattleAreaNode : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://vimqab4gqsdhh" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemBattleAreaNode(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemBattleAreaNodeLogic logic => (ItemBattleAreaNodeLogic) _logic;

    public Controller stateController;
    public Controller typeController;
    public FGUILoader iconLoader;
    public FGUILoader iconLoader2;
    public FGUITextField placeLb;

    public ItemBattleAreaNode(string subName) : base(subName)
    {
        _logic = new ItemBattleAreaNodeLogic(subName);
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
                typeController = GetControllerAt(1);
                iconLoader = (FGUILoader)GetChildAt(0);
                iconLoader2 = (FGUILoader)GetChildAt(1);
                placeLb = (FGUITextField)GetChildAt(9);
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
    public static ItemBattleAreaNode create(string subModelName = ItemBattleAreaNode.KEYS.none)
    {
        string uuid = ItemBattleAreaNode.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemBattleAreaNode.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemBattleAreaNode;
    }

}

public partial class ItemBattleAreaNodeLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemBattleAreaNode model => (ItemBattleAreaNode) _model;

    public ItemBattleAreaNodeLogic(string subModelName = "none"):base("ItemBattleAreaNode",subModelName)
    {
    }

}