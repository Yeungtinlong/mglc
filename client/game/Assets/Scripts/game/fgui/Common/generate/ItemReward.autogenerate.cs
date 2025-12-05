/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemReward : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public const string style2 = "style2";
        public const string style1 = "style1";
        public const string style3 = "style3";
        public static SMap < string, string > uuidDict = new SMap<string, string>(4)
        {
            { "none", "ui://qqeb7ivjkeruoy1ols" },
            { "style2", "ui://qqeb7ivjmlwwt" },
            { "style1", "ui://qqeb7ivjoexvoy1om3" },
            { "style3", "ui://qqeb7ivjsw3loy1oo0" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemReward(KEYS.none));
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.style2], () => new ItemReward(KEYS.style2));
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.style1], () => new ItemReward(KEYS.style1));
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.style3], () => new ItemReward(KEYS.style3));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemRewardLogic logic => (ItemRewardLogic) _logic;

    public FGUILoader bgLoader;
    public FGUILoader iconLoader;
    public FGUITextField numLb;
    public GImage pieceImg;

    public ItemReward(string subName) : base(subName)
    {
        _logic = new ItemRewardLogic(subName);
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
                bgLoader = (FGUILoader)GetChildAt(0);
                iconLoader = (FGUILoader)GetChildAt(1);
                numLb = (FGUITextField)GetChildAt(2);
                pieceImg = (GImage)GetChildAt(3);
            }
            else if (subName == KEYS.style2)
            {
                bgLoader = (FGUILoader)GetChildAt(0);
                iconLoader = (FGUILoader)GetChildAt(1);
                numLb = (FGUITextField)GetChildAt(2);
                pieceImg = (GImage)GetChildAt(3);
            }
            else if (subName == KEYS.style1)
            {
                bgLoader = (FGUILoader)GetChildAt(0);
                iconLoader = (FGUILoader)GetChildAt(1);
                numLb = (FGUITextField)GetChildAt(2);
                pieceImg = (GImage)GetChildAt(3);
            }
            else if (subName == KEYS.style3)
            {
                bgLoader = (FGUILoader)GetChildAt(0);
                iconLoader = (FGUILoader)GetChildAt(1);
                numLb = (FGUITextField)GetChildAt(2);
                pieceImg = (GImage)GetChildAt(3);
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
    public static ItemReward create(string subModelName = ItemReward.KEYS.none)
    {
        string uuid = ItemReward.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemReward.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemReward;
    }

}

public partial class ItemRewardLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemReward model => (ItemReward) _model;

    public ItemRewardLogic(string subModelName = "none"):base("ItemReward",subModelName)
    {
    }

}