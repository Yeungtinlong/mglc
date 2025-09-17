/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemMainArrow : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://jnq181g9rdox4" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemMainArrow(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemMainArrowLogic logic => (ItemMainArrowLogic) _logic;

    public Controller dirController;
    public GImage arrowImg;
    public ItemRedPoint redPointComp;

    public ItemMainArrow(string subName) : base(subName)
    {
        _logic = new ItemMainArrowLogic(subName);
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
                dirController = GetControllerAt(0);
                arrowImg = (GImage)GetChildAt(0);
                redPointComp = (ItemRedPoint)GetChildAt(1);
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
    public static ItemMainArrow create(string subModelName = ItemMainArrow.KEYS.none)
    {
        string uuid = ItemMainArrow.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemMainArrow.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemMainArrow;
    }

}

public partial class ItemMainArrowLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemMainArrow model => (ItemMainArrow) _model;

    public ItemMainArrowLogic(string subModelName = "none"):base("ItemMainArrow",subModelName)
    {
    }

}