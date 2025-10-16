/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemBattleWarn : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://6xofei9foexv1z" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemBattleWarn(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemBattleWarnLogic logic => (ItemBattleWarnLogic) _logic;

    public ItemBattleWarnContent contentComp;
    public Transition openAni;
    public Transition closeAni;

    public ItemBattleWarn(string subName) : base(subName)
    {
        _logic = new ItemBattleWarnLogic(subName);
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
                contentComp = (ItemBattleWarnContent)GetChildAt(0);
                openAni = GetTransitionAt(0);
                closeAni = GetTransitionAt(1);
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
    public static ItemBattleWarn create(string subModelName = ItemBattleWarn.KEYS.none)
    {
        string uuid = ItemBattleWarn.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemBattleWarn.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemBattleWarn;
    }

}

public partial class ItemBattleWarnLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemBattleWarn model => (ItemBattleWarn) _model;

    public ItemBattleWarnLogic(string subModelName = "none"):base("ItemBattleWarn",subModelName)
    {
    }

}