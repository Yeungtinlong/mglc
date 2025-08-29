/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemChapterRewardRes : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://acuve215hee62" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemChapterRewardRes(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemChapterRewardResLogic logic => (ItemChapterRewardResLogic) _logic;

    public Controller stateController;
    public ItemEffectObj effectComp;
    public ItemRes1 resComp;

    public ItemChapterRewardRes(string subName) : base(subName)
    {
        _logic = new ItemChapterRewardResLogic(subName);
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
                stateController = GetControllerAt(0);
                effectComp = (ItemEffectObj)GetChildAt(0);
                resComp = (ItemRes1)GetChildAt(1);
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
    public static ItemChapterRewardRes create(string subModelName = ItemChapterRewardRes.KEYS.none)
    {
        string uuid = ItemChapterRewardRes.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemChapterRewardRes.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemChapterRewardRes;
    }

}

public partial class ItemChapterRewardResLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemChapterRewardRes model => (ItemChapterRewardRes) _model;

    public ItemChapterRewardResLogic(string subModelName = "none"):base("ItemChapterRewardRes",subModelName)
    {
    }

}