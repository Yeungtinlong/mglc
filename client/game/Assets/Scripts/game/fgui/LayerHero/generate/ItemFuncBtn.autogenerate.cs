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
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://9647a42kfawbeaaa5m" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemFuncBtn(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemFuncBtnLogic logic => (ItemFuncBtnLogic) _logic;

    public FGUILoader fireLoader;
    public ItemRedPoint redPoint;
    public ItemEffectObj effectObj;
    public Transition fire;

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
            if (subName == KEYS.none)
            {
                fireLoader = (FGUILoader)GetChildAt(0);
                redPoint = (ItemRedPoint)GetChildAt(3);
                effectObj = (ItemEffectObj)GetChildAt(4);
                fire = GetTransitionAt(0);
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