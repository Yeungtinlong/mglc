/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemChapterRewardList : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://acuve215hee63" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemChapterRewardList(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemChapterRewardListLogic logic => (ItemChapterRewardListLogic) _logic;

    public GList rewardList;

    public ItemChapterRewardList(string subName) : base(subName)
    {
        _logic = new ItemChapterRewardListLogic(subName);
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
                rewardList = (GList)GetChildAt(0);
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
    public static ItemChapterRewardList create(string subModelName = ItemChapterRewardList.KEYS.none)
    {
        string uuid = ItemChapterRewardList.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemChapterRewardList.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemChapterRewardList;
    }

}

public partial class ItemChapterRewardListLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemChapterRewardList model => (ItemChapterRewardList) _model;

    public ItemChapterRewardListLogic(string subModelName = "none"):base("ItemChapterRewardList",subModelName)
    {
    }

}