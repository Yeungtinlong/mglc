/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemEffectObj : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://qqeb7ivjg9rxeaaa37" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemEffectObj(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemEffectObjLogic logic => (ItemEffectObjLogic) _logic;

    public GGraph effectObj;

    public ItemEffectObj(string subName) : base(subName)
    {
        _logic = new ItemEffectObjLogic(subName);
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
                effectObj = (GGraph)GetChildAt(0);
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
    public static ItemEffectObj create(string subModelName = ItemEffectObj.KEYS.none)
    {
        string uuid = ItemEffectObj.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemEffectObj.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemEffectObj;
    }

}

public partial class ItemEffectObjLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemEffectObj model => (ItemEffectObj) _model;

    public ItemEffectObjLogic(string subModelName = "none"):base("ItemEffectObj",subModelName)
    {
    }

}