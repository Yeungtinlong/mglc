/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemMainLevelRewardInfo : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://jnq181g9mlwwu" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemMainLevelRewardInfo(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemMainLevelRewardInfoLogic logic => (ItemMainLevelRewardInfoLogic) _logic;

    public GList rewardInfoList;

    public ItemMainLevelRewardInfo(string subName) : base(subName)
    {
        _logic = new ItemMainLevelRewardInfoLogic(subName);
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
                rewardInfoList = (GList)GetChildAt(2);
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
    public static ItemMainLevelRewardInfo create(string subModelName = ItemMainLevelRewardInfo.KEYS.none)
    {
        string uuid = ItemMainLevelRewardInfo.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemMainLevelRewardInfo.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemMainLevelRewardInfo;
    }

}

public partial class ItemMainLevelRewardInfoLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemMainLevelRewardInfo model => (ItemMainLevelRewardInfo) _model;

    public ItemMainLevelRewardInfoLogic(string subModelName = "none"):base("ItemMainLevelRewardInfo",subModelName)
    {
    }

}