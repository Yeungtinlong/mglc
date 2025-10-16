/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemBattleRed : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://6xofei9foexv21" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemBattleRed(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemBattleRedLogic logic => (ItemBattleRedLogic) _logic;

    public GImage bgImg;
    public Transition t0;

    public ItemBattleRed(string subName) : base(subName)
    {
        _logic = new ItemBattleRedLogic(subName);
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
                bgImg = (GImage)GetChildAt(3);
                t0 = GetTransitionAt(0);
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
    public static ItemBattleRed create(string subModelName = ItemBattleRed.KEYS.none)
    {
        string uuid = ItemBattleRed.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemBattleRed.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemBattleRed;
    }

}

public partial class ItemBattleRedLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemBattleRed model => (ItemBattleRed) _model;

    public ItemBattleRedLogic(string subModelName = "none"):base("ItemBattleRed",subModelName)
    {
    }

}