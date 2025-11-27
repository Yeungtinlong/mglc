/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemTaskNavBtn : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://374je6k7kh1lc" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemTaskNavBtn(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemTaskNavBtnLogic logic => (ItemTaskNavBtnLogic) _logic;

    public ItemRedPoint redPointComp;

    public ItemTaskNavBtn(string subName) : base(subName)
    {
        _logic = new ItemTaskNavBtnLogic(subName);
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
    public static ItemTaskNavBtn create(string subModelName = ItemTaskNavBtn.KEYS.none)
    {
        string uuid = ItemTaskNavBtn.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemTaskNavBtn.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemTaskNavBtn;
    }

}

public partial class ItemTaskNavBtnLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemTaskNavBtn model => (ItemTaskNavBtn) _model;

    public ItemTaskNavBtnLogic(string subModelName = "none"):base("ItemTaskNavBtn",subModelName)
    {
    }

}