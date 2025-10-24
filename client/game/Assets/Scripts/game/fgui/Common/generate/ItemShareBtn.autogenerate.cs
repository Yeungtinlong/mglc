/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemShareBtn : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://qqeb7ivjkcusoy1omd" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemShareBtn(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemShareBtnLogic logic => (ItemShareBtnLogic) _logic;

    public GImage bgImg;
    public GGroup gInfo;

    public ItemShareBtn(string subName) : base(subName)
    {
        _logic = new ItemShareBtnLogic(subName);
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
                bgImg = (GImage)GetChildAt(0);
                gInfo = (GGroup)GetChildAt(3);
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
    public static ItemShareBtn create(string subModelName = ItemShareBtn.KEYS.none)
    {
        string uuid = ItemShareBtn.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemShareBtn.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemShareBtn;
    }

}

public partial class ItemShareBtnLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemShareBtn model => (ItemShareBtn) _model;

    public ItemShareBtnLogic(string subModelName = "none"):base("ItemShareBtn",subModelName)
    {
    }

}