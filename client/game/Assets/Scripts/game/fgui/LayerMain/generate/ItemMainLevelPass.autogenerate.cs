/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemMainLevelPass : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://jnq181g9rdoxd" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemMainLevelPass(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemMainLevelPassLogic logic => (ItemMainLevelPassLogic) _logic;

    public Controller stateController;
    public FGUITextField descLb;
    public ItemRedPoint redPointComp;

    public ItemMainLevelPass(string subName) : base(subName)
    {
        _logic = new ItemMainLevelPassLogic(subName);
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
                descLb = (FGUITextField)GetChildAt(2);
                redPointComp = (ItemRedPoint)GetChildAt(3);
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
    public static ItemMainLevelPass create(string subModelName = ItemMainLevelPass.KEYS.none)
    {
        string uuid = ItemMainLevelPass.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemMainLevelPass.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemMainLevelPass;
    }

}

public partial class ItemMainLevelPassLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemMainLevelPass model => (ItemMainLevelPass) _model;

    public ItemMainLevelPassLogic(string subModelName = "none"):base("ItemMainLevelPass",subModelName)
    {
    }

}