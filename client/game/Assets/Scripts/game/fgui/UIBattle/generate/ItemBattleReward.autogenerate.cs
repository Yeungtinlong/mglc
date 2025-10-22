/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemBattleReward : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://6xofei9fkcus2i" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemBattleReward(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemBattleRewardLogic logic => (ItemBattleRewardLogic) _logic;

    public FGUITextField rewardDescLb;
    public GList rewardList;

    public ItemBattleReward(string subName) : base(subName)
    {
        _logic = new ItemBattleRewardLogic(subName);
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
                rewardDescLb = (FGUITextField)GetChildAt(1);
                rewardList = (GList)GetChildAt(4);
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
    public static ItemBattleReward create(string subModelName = ItemBattleReward.KEYS.none)
    {
        string uuid = ItemBattleReward.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemBattleReward.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemBattleReward;
    }

}

public partial class ItemBattleRewardLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemBattleReward model => (ItemBattleReward) _model;

    public ItemBattleRewardLogic(string subModelName = "none"):base("ItemBattleReward",subModelName)
    {
    }

}