/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemTaskExp : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://374je6k7kh1lk" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemTaskExp(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemTaskExpLogic logic => (ItemTaskExpLogic) _logic;

    public Controller stateController;
    public FGUITextField expLb;
    public ItemRedPoint redPointComp;

    public ItemTaskExp(string subName) : base(subName)
    {
        _logic = new ItemTaskExpLogic(subName);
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
    public static ItemTaskExp create(string subModelName = ItemTaskExp.KEYS.none)
    {
        string uuid = ItemTaskExp.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemTaskExp.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemTaskExp;
    }

}

public partial class ItemTaskExpLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemTaskExp model => (ItemTaskExp) _model;

    public ItemTaskExpLogic(string subModelName = "none"):base("ItemTaskExp",subModelName)
    {
    }

}