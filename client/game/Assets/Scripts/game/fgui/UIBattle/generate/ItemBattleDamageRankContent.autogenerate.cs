/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemBattleDamageRankContent : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://6xofei9fkcus2h" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemBattleDamageRankContent(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemBattleDamageRankContentLogic logic => (ItemBattleDamageRankContentLogic) _logic;

    public FGUITextField statDescLb;
    public GList rankList;

    public ItemBattleDamageRankContent(string subName) : base(subName)
    {
        _logic = new ItemBattleDamageRankContentLogic(subName);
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
                statDescLb = (FGUITextField)GetChildAt(0);
                rankList = (GList)GetChildAt(2);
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
    public static ItemBattleDamageRankContent create(string subModelName = ItemBattleDamageRankContent.KEYS.none)
    {
        string uuid = ItemBattleDamageRankContent.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemBattleDamageRankContent.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemBattleDamageRankContent;
    }

}

public partial class ItemBattleDamageRankContentLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemBattleDamageRankContent model => (ItemBattleDamageRankContent) _model;

    public ItemBattleDamageRankContentLogic(string subModelName = "none"):base("ItemBattleDamageRankContent",subModelName)
    {
    }

}