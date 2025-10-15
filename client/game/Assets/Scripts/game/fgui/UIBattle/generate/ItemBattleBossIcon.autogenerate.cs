/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemBattleBossIcon : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://6xofei9foexv1v" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemBattleBossIcon(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemBattleBossIconLogic logic => (ItemBattleBossIconLogic) _logic;

    public GImage bossImg;

    public ItemBattleBossIcon(string subName) : base(subName)
    {
        _logic = new ItemBattleBossIconLogic(subName);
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
                bossImg = (GImage)GetChildAt(0);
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
    public static ItemBattleBossIcon create(string subModelName = ItemBattleBossIcon.KEYS.none)
    {
        string uuid = ItemBattleBossIcon.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemBattleBossIcon.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemBattleBossIcon;
    }

}

public partial class ItemBattleBossIconLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemBattleBossIcon model => (ItemBattleBossIcon) _model;

    public ItemBattleBossIconLogic(string subModelName = "none"):base("ItemBattleBossIcon",subModelName)
    {
    }

}