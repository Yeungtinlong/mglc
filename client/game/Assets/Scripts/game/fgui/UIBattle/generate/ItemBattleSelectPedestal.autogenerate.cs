/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemBattleSelectPedestal : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://6xofei9ftyyi2e" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemBattleSelectPedestal(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemBattleSelectPedestalLogic logic => (ItemBattleSelectPedestalLogic) _logic;

    public GButton cardBtn;

    public ItemBattleSelectPedestal(string subName) : base(subName)
    {
        _logic = new ItemBattleSelectPedestalLogic(subName);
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
                cardBtn = (GButton)GetChildAt(0);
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
    public static ItemBattleSelectPedestal create(string subModelName = ItemBattleSelectPedestal.KEYS.none)
    {
        string uuid = ItemBattleSelectPedestal.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemBattleSelectPedestal.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemBattleSelectPedestal;
    }

}

public partial class ItemBattleSelectPedestalLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemBattleSelectPedestal model => (ItemBattleSelectPedestal) _model;

    public ItemBattleSelectPedestalLogic(string subModelName = "none"):base("ItemBattleSelectPedestal",subModelName)
    {
    }

}