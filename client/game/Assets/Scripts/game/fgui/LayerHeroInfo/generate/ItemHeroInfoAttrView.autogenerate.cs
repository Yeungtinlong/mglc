/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemHeroInfoAttrView : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://7qs1qymqfs12h" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemHeroInfoAttrView(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemHeroInfoAttrViewLogic logic => (ItemHeroInfoAttrViewLogic) _logic;

    public GImage progressBar;
    public FGUITextField expLb;
    public FGUITextField levelLb;
    public GList attrList;
    public GList skillList;
    public GButton detailBtn;
    public GList resList;
    public GGroup resGroup;
    public ItemEffectObj effectObj;

    public ItemHeroInfoAttrView(string subName) : base(subName)
    {
        _logic = new ItemHeroInfoAttrViewLogic(subName);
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
                progressBar = (GImage)GetChildAt(2);
                expLb = (FGUITextField)GetChildAt(3);
                levelLb = (FGUITextField)GetChildAt(6);
                attrList = (GList)GetChildAt(7);
                skillList = (GList)GetChildAt(8);
                detailBtn = (GButton)GetChildAt(9);
                resList = (GList)GetChildAt(11);
                resGroup = (GGroup)GetChildAt(12);
                effectObj = (ItemEffectObj)GetChildAt(13);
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
    public static ItemHeroInfoAttrView create(string subModelName = ItemHeroInfoAttrView.KEYS.none)
    {
        string uuid = ItemHeroInfoAttrView.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemHeroInfoAttrView.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemHeroInfoAttrView;
    }

}

public partial class ItemHeroInfoAttrViewLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemHeroInfoAttrView model => (ItemHeroInfoAttrView) _model;

    public ItemHeroInfoAttrViewLogic(string subModelName = "none"):base("ItemHeroInfoAttrView",subModelName)
    {
    }

}