/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemBattleStation : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://6xofei9foexv1u" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemBattleStation(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemBattleStationLogic logic => (ItemBattleStationLogic) _logic;

    public GImage bgImg;
    public GImage proImg;
    public GImage posImg;
    public GGraph posGra;

    public ItemBattleStation(string subName) : base(subName)
    {
        _logic = new ItemBattleStationLogic(subName);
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
                bgImg = (GImage)GetChildAt(0);
                proImg = (GImage)GetChildAt(1);
                posImg = (GImage)GetChildAt(2);
                posGra = (GGraph)GetChildAt(3);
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
    public static ItemBattleStation create(string subModelName = ItemBattleStation.KEYS.none)
    {
        string uuid = ItemBattleStation.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemBattleStation.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemBattleStation;
    }

}

public partial class ItemBattleStationLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemBattleStation model => (ItemBattleStation) _model;

    public ItemBattleStationLogic(string subModelName = "none"):base("ItemBattleStation",subModelName)
    {
    }

}