/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemFuncBtn : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public const string style_yxq = "style_yxq";
        public const string style_yqyl = "style_yqyl";
        public const string style_phb = "style_phb";
        public const string style_rc = "style_rc";
        public const string style_zbs = "style_zbs";
        public const string style_czhl = "style_czhl";
        public static SMap < string, string > uuidDict = new SMap<string, string>(7)
        {
            { "style_yxq", "ui://qqeb7ivjlf1a12" },
            { "style_yqyl", "ui://qqeb7ivjlf1a13" },
            { "style_phb", "ui://qqeb7ivjlf1aoy1onr" },
            { "style_rc", "ui://qqeb7ivjlf1aoy1ons" },
            { "style_zbs", "ui://qqeb7ivjlf1aoy1ont" },
            { "style_czhl", "ui://qqeb7ivjlf1aoy1onu" },
            { "none", "ui://qqeb7ivjrdoxoy1oku" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.style_yxq], () => new ItemFuncBtn(KEYS.style_yxq));
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.style_yqyl], () => new ItemFuncBtn(KEYS.style_yqyl));
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.style_phb], () => new ItemFuncBtn(KEYS.style_phb));
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.style_rc], () => new ItemFuncBtn(KEYS.style_rc));
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.style_zbs], () => new ItemFuncBtn(KEYS.style_zbs));
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.style_czhl], () => new ItemFuncBtn(KEYS.style_czhl));
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemFuncBtn(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemFuncBtnLogic logic => (ItemFuncBtnLogic) _logic;

    public ItemRedPoint redPointComp;

    public ItemFuncBtn(string subName) : base(subName)
    {
        _logic = new ItemFuncBtnLogic(subName);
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
            if (subName == KEYS.style_yxq)
            {
                redPointComp = (ItemRedPoint)GetChildAt(2);
            }
            else if (subName == KEYS.style_yqyl)
            {
                redPointComp = (ItemRedPoint)GetChildAt(2);
            }
            else if (subName == KEYS.style_phb)
            {
                redPointComp = (ItemRedPoint)GetChildAt(2);
            }
            else if (subName == KEYS.style_rc)
            {
                redPointComp = (ItemRedPoint)GetChildAt(2);
            }
            else if (subName == KEYS.style_zbs)
            {
                redPointComp = (ItemRedPoint)GetChildAt(2);
            }
            else if (subName == KEYS.style_czhl)
            {
                redPointComp = (ItemRedPoint)GetChildAt(2);
            }
            else if (subName == KEYS.none)
            {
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
    public static ItemFuncBtn create(string subModelName = ItemFuncBtn.KEYS.none)
    {
        string uuid = ItemFuncBtn.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemFuncBtn.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemFuncBtn;
    }

}

public partial class ItemFuncBtnLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemFuncBtn model => (ItemFuncBtn) _model;

    public ItemFuncBtnLogic(string subModelName = "none"):base("ItemFuncBtn",subModelName)
    {
    }

}