/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemShopDayReward : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://112n83yxkcusd" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemShopDayReward(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemShopDayRewardLogic logic => (ItemShopDayRewardLogic) _logic;

    public FGUILoader iconLoader;
    public FGUITextField numLb;

    public ItemShopDayReward(string subName) : base(subName)
    {
        _logic = new ItemShopDayRewardLogic(subName);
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
                iconLoader = (FGUILoader)GetChildAt(1);
                numLb = (FGUITextField)GetChildAt(2);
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
    public static ItemShopDayReward create(string subModelName = ItemShopDayReward.KEYS.none)
    {
        string uuid = ItemShopDayReward.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemShopDayReward.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemShopDayReward;
    }

}

public partial class ItemShopDayRewardLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemShopDayReward model => (ItemShopDayReward) _model;

    public ItemShopDayRewardLogic(string subModelName = "none"):base("ItemShopDayReward",subModelName)
    {
    }

}