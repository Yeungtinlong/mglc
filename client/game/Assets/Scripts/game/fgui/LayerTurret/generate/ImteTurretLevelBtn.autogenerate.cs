/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ImteTurretLevelBtn : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://17jkdhz6k7ei9" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ImteTurretLevelBtn(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ImteTurretLevelBtnLogic logic => (ImteTurretLevelBtnLogic) _logic;

    public FGUITextField levelDescLb;
    public FGUITextField numLb;

    public ImteTurretLevelBtn(string subName) : base(subName)
    {
        _logic = new ImteTurretLevelBtnLogic(subName);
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
                levelDescLb = (FGUITextField)GetChildAt(1);
                numLb = (FGUITextField)GetChildAt(4);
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
    public static ImteTurretLevelBtn create(string subModelName = ImteTurretLevelBtn.KEYS.none)
    {
        string uuid = ImteTurretLevelBtn.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ImteTurretLevelBtn.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ImteTurretLevelBtn;
    }

}

public partial class ImteTurretLevelBtnLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ImteTurretLevelBtn model => (ImteTurretLevelBtn) _model;

    public ImteTurretLevelBtnLogic(string subModelName = "none"):base("ImteTurretLevelBtn",subModelName)
    {
    }

}