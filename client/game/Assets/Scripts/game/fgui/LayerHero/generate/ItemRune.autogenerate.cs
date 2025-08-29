/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemRune : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://9647a42krvv8eaaa6c" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemRune(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemRuneLogic logic => (ItemRuneLogic) _logic;

    public ItemEffectObj bgEffect;
    public ItemEffectObj tailEffect;
    public FGUILoader quaLoader;
    public FGUILoader resLoader;
    public FGUITextField countLb;
    public FGUITextField nameLb;
    public GImage newTip;
    public ItemEffectObj heroicPieceEffect;

    public ItemRune(string subName) : base(subName)
    {
        _logic = new ItemRuneLogic(subName);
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
                bgEffect = (ItemEffectObj)GetChildAt(0);
                tailEffect = (ItemEffectObj)GetChildAt(1);
                quaLoader = (FGUILoader)GetChildAt(2);
                resLoader = (FGUILoader)GetChildAt(3);
                countLb = (FGUITextField)GetChildAt(4);
                nameLb = (FGUITextField)GetChildAt(5);
                newTip = (GImage)GetChildAt(6);
                heroicPieceEffect = (ItemEffectObj)GetChildAt(7);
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
    public static ItemRune create(string subModelName = ItemRune.KEYS.none)
    {
        string uuid = ItemRune.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemRune.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemRune;
    }

}

public partial class ItemRuneLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemRune model => (ItemRune) _model;

    public ItemRuneLogic(string subModelName = "none"):base("ItemRune",subModelName)
    {
    }

}