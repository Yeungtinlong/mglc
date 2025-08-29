/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemChapterReward : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://acuve215hee64" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemChapterReward(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemChapterRewardLogic logic => (ItemChapterRewardLogic) _logic;

    public Controller stateController;
    public GList rewardList;
    public FGUITextField nameLb;

    public ItemChapterReward(string subName) : base(subName)
    {
        _logic = new ItemChapterRewardLogic(subName);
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
                rewardList = (GList)GetChildAt(2);
                nameLb = (FGUITextField)GetChildAt(3);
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
    public static ItemChapterReward create(string subModelName = ItemChapterReward.KEYS.none)
    {
        string uuid = ItemChapterReward.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemChapterReward.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemChapterReward;
    }

}

public partial class ItemChapterRewardLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemChapterReward model => (ItemChapterReward) _model;

    public ItemChapterRewardLogic(string subModelName = "none"):base("ItemChapterReward",subModelName)
    {
    }

}