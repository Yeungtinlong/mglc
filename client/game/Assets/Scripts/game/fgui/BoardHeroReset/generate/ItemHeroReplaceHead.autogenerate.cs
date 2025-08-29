/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemHeroReplaceHead : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://xjyj6wr7eaue7" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemHeroReplaceHead(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemHeroReplaceHeadLogic logic => (ItemHeroReplaceHeadLogic) _logic;

    public Controller stateContoller;
    public Controller campController;
    public FGUILoader qualityLoader;
    public FGUILoader heroLoader;
    public FGUITextField levelLb;
    public FGUILoader campLoader;
    public FGUITextField nameLb;
    public GImage selectIcon;

    public ItemHeroReplaceHead(string subName) : base(subName)
    {
        _logic = new ItemHeroReplaceHeadLogic(subName);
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
                stateContoller = GetControllerAt(0);
                campController = GetControllerAt(2);
                qualityLoader = (FGUILoader)GetChildAt(2);
                heroLoader = (FGUILoader)GetChildAt(3);
                levelLb = (FGUITextField)GetChildAt(4);
                campLoader = (FGUILoader)GetChildAt(5);
                nameLb = (FGUITextField)GetChildAt(6);
                selectIcon = (GImage)GetChildAt(8);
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
    public static ItemHeroReplaceHead create(string subModelName = ItemHeroReplaceHead.KEYS.none)
    {
        string uuid = ItemHeroReplaceHead.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemHeroReplaceHead.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemHeroReplaceHead;
    }

}

public partial class ItemHeroReplaceHeadLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemHeroReplaceHead model => (ItemHeroReplaceHead) _model;

    public ItemHeroReplaceHeadLogic(string subModelName = "none"):base("ItemHeroReplaceHead",subModelName)
    {
    }

}