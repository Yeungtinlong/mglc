/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemMagic : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://5gkfwwzph9of3" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemMagic(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemMagicLogic logic => (ItemMagicLogic) _logic;

    public Controller nameController;
    public FGUILoader qualityLoader;
    public FGUILoader iconLoader;
    public GImage newIcon;
    public FGUILoader heroLoader;
    public FGUITextField levelLb;
    public FGUITextField nameLb;

    public ItemMagic(string subName) : base(subName)
    {
        _logic = new ItemMagicLogic(subName);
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
                nameController = GetControllerAt(0);
                qualityLoader = (FGUILoader)GetChildAt(0);
                iconLoader = (FGUILoader)GetChildAt(1);
                newIcon = (GImage)GetChildAt(2);
                heroLoader = (FGUILoader)GetChildAt(3);
                levelLb = (FGUITextField)GetChildAt(4);
                nameLb = (FGUITextField)GetChildAt(5);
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
    public static ItemMagic create(string subModelName = ItemMagic.KEYS.none)
    {
        string uuid = ItemMagic.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemMagic.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemMagic;
    }

}

public partial class ItemMagicLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemMagic model => (ItemMagic) _model;

    public ItemMagicLogic(string subModelName = "none"):base("ItemMagic",subModelName)
    {
    }

}