/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemBattleStat : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://6xofei9fnej21g" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemBattleStat(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemBattleStatLogic logic => (ItemBattleStatLogic) _logic;

    public ItemNullBtn maskBtn;
    public FGUITextField titleLb;
    public GList rankList;

    public ItemBattleStat(string subName) : base(subName)
    {
        _logic = new ItemBattleStatLogic(subName);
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
                maskBtn = (ItemNullBtn)GetChildAt(0);
                titleLb = (FGUITextField)GetChildAt(3);
                rankList = (GList)GetChildAt(5);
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
    public static ItemBattleStat create(string subModelName = ItemBattleStat.KEYS.none)
    {
        string uuid = ItemBattleStat.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemBattleStat.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemBattleStat;
    }

}

public partial class ItemBattleStatLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemBattleStat model => (ItemBattleStat) _model;

    public ItemBattleStatLogic(string subModelName = "none"):base("ItemBattleStat",subModelName)
    {
    }

}