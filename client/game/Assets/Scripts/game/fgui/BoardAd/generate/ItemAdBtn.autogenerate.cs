/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemAdBtn : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public const string small = "small";
        public static SMap < string, string > uuidDict = new SMap<string, string>(2)
        {
            { "small", "ui://ap4r4bcno5q63" },
            { "none", "ui://ap4r4bcnu93t2" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.small], () => new ItemAdBtn(KEYS.small));
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemAdBtn(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemAdBtnLogic logic => (ItemAdBtnLogic) _logic;

    public GImage adImg;

    public ItemAdBtn(string subName) : base(subName)
    {
        _logic = new ItemAdBtnLogic(subName);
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
            if (subName == KEYS.small)
            {
                adImg = (GImage)GetChildAt(1);
            }
            else if (subName == KEYS.none)
            {
                adImg = (GImage)GetChildAt(1);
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
    public static ItemAdBtn create(string subModelName = ItemAdBtn.KEYS.none)
    {
        string uuid = ItemAdBtn.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemAdBtn.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemAdBtn;
    }

}

public partial class ItemAdBtnLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemAdBtn model => (ItemAdBtn) _model;

    public ItemAdBtnLogic(string subModelName = "none"):base("ItemAdBtn",subModelName)
    {
    }

}