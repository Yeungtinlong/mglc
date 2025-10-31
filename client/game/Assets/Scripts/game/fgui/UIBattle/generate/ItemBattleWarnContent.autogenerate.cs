/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemBattleWarnContent : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://6xofei9foexv20" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemBattleWarnContent(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemBattleWarnContentLogic logic => (ItemBattleWarnContentLogic) _logic;

    public FGUITextField warnLb;
    public FGUITextField numLb;
    public FGUILoader renLoader;
    public Transition t0;
    public Transition renAni;

    public ItemBattleWarnContent(string subName) : base(subName)
    {
        _logic = new ItemBattleWarnContentLogic(subName);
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
                warnLb = (FGUITextField)GetChildAt(1);
                numLb = (FGUITextField)GetChildAt(2);
                renLoader = (FGUILoader)GetChildAt(3);
                t0 = GetTransitionAt(0);
                renAni = GetTransitionAt(1);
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
    public static ItemBattleWarnContent create(string subModelName = ItemBattleWarnContent.KEYS.none)
    {
        string uuid = ItemBattleWarnContent.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemBattleWarnContent.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemBattleWarnContent;
    }

}

public partial class ItemBattleWarnContentLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemBattleWarnContent model => (ItemBattleWarnContent) _model;

    public ItemBattleWarnContentLogic(string subModelName = "none"):base("ItemBattleWarnContent",subModelName)
    {
    }

}