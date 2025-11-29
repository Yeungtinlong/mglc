/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemMainGoBtn : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://jnq181g9lf1a15" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemMainGoBtn(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemMainGoBtnLogic logic => (ItemMainGoBtnLogic) _logic;

    public FGUITextField titleLb;
    public Transition t0;

    public ItemMainGoBtn(string subName) : base(subName)
    {
        _logic = new ItemMainGoBtnLogic(subName);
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
                titleLb = (FGUITextField)GetChildAt(1);
                t0 = GetTransitionAt(0);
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
    public static ItemMainGoBtn create(string subModelName = ItemMainGoBtn.KEYS.none)
    {
        string uuid = ItemMainGoBtn.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemMainGoBtn.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemMainGoBtn;
    }

}

public partial class ItemMainGoBtnLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemMainGoBtn model => (ItemMainGoBtn) _model;

    public ItemMainGoBtnLogic(string subModelName = "none"):base("ItemMainGoBtn",subModelName)
    {
    }

}