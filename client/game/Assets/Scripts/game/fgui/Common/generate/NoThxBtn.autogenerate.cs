/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class NoThxBtn : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://qqeb7ivjez21oy1omu" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new NoThxBtn(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public NoThxBtnLogic logic => (NoThxBtnLogic) _logic;

    public FGUITextField thxLb;

    public NoThxBtn(string subName) : base(subName)
    {
        _logic = new NoThxBtnLogic(subName);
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
                thxLb = (FGUITextField)GetChildAt(0);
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
    public static NoThxBtn create(string subModelName = NoThxBtn.KEYS.none)
    {
        string uuid = NoThxBtn.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[NoThxBtn.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as NoThxBtn;
    }

}

public partial class NoThxBtnLogic : ItemLogic
{

    /** 模块类型从定义 */
    public NoThxBtn model => (NoThxBtn) _model;

    public NoThxBtnLogic(string subModelName = "none"):base("NoThxBtn",subModelName)
    {
    }

}