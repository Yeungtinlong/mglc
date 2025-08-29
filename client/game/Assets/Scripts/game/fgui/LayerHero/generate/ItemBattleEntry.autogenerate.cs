/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemBattleEntry : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://9647a42k950qeaaa6h" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemBattleEntry(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemBattleEntryLogic logic => (ItemBattleEntryLogic) _logic;

    public ItemSpineAnim battleAnim;
    public ItemRedPoint redPoint;

    public ItemBattleEntry(string subName) : base(subName)
    {
        _logic = new ItemBattleEntryLogic(subName);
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
                battleAnim = (ItemSpineAnim)GetChildAt(0);
                redPoint = (ItemRedPoint)GetChildAt(1);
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
    public static ItemBattleEntry create(string subModelName = ItemBattleEntry.KEYS.none)
    {
        string uuid = ItemBattleEntry.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemBattleEntry.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemBattleEntry;
    }

}

public partial class ItemBattleEntryLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemBattleEntry model => (ItemBattleEntry) _model;

    public ItemBattleEntryLogic(string subModelName = "none"):base("ItemBattleEntry",subModelName)
    {
    }

}