/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemMainChapterIcon : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://jnq181g9upueo" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemMainChapterIcon(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemMainChapterIconLogic logic => (ItemMainChapterIconLogic) _logic;

    public Controller stateController;
    public GImage iconLoader;

    public ItemMainChapterIcon(string subName) : base(subName)
    {
        _logic = new ItemMainChapterIconLogic(subName);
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
                stateController = GetControllerAt(0);
                iconLoader = (GImage)GetChildAt(0);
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
    public static ItemMainChapterIcon create(string subModelName = ItemMainChapterIcon.KEYS.none)
    {
        string uuid = ItemMainChapterIcon.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemMainChapterIcon.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemMainChapterIcon;
    }

}

public partial class ItemMainChapterIconLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemMainChapterIcon model => (ItemMainChapterIcon) _model;

    public ItemMainChapterIconLogic(string subModelName = "none"):base("ItemMainChapterIcon",subModelName)
    {
    }

}