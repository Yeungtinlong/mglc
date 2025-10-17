/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemSelectCard : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://6xofei9ftyyi5" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemSelectCard(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemSelectCardLogic logic => (ItemSelectCardLogic) _logic;

    public Controller resController;
    public Controller qualityController;
    public Controller stateController;
    public FGUILoader iconLoader;
    public FGUITextField nameLb;
    public FGUITextField numLb;
    public FGUITextField soulNumLb;
    public FGUITextField descLb;

    public ItemSelectCard(string subName) : base(subName)
    {
        _logic = new ItemSelectCardLogic(subName);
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
                resController = GetControllerAt(0);
                qualityController = GetControllerAt(1);
                stateController = GetControllerAt(2);
                iconLoader = (FGUILoader)GetChildAt(3);
                nameLb = (FGUITextField)GetChildAt(4);
                numLb = (FGUITextField)GetChildAt(5);
                soulNumLb = (FGUITextField)GetChildAt(7);
                descLb = (FGUITextField)GetChildAt(8);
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
    public static ItemSelectCard create(string subModelName = ItemSelectCard.KEYS.none)
    {
        string uuid = ItemSelectCard.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemSelectCard.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemSelectCard;
    }

}

public partial class ItemSelectCardLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemSelectCard model => (ItemSelectCard) _model;

    public ItemSelectCardLogic(string subModelName = "none"):base("ItemSelectCard",subModelName)
    {
    }

}