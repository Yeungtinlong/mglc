/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class pageHeroInfoEquip : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://7qs1qymqdgpp1c" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new pageHeroInfoEquip(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public pageHeroInfoEquipLogic logic => (pageHeroInfoEquipLogic) _logic;

    public Controller equipDetailController;
    public ItemHeroInfoEquipView equipView;
    public ItemPower powerComp;
    public GGraph mask;
    public ItemHeroInfoEquipDetail detailComp1;
    public ItemHeroInfoEquipDetail detailComp2;
    public GList equipList;
    public GButton putOnAllBtn;
    public GButton takeOffAllBtn;

    public pageHeroInfoEquip(string subName) : base(subName)
    {
        _logic = new pageHeroInfoEquipLogic(subName);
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
                equipDetailController = GetControllerAt(0);
                equipView = (ItemHeroInfoEquipView)GetChildAt(0);
                powerComp = (ItemPower)GetChildAt(1);
                mask = (GGraph)GetChildAt(2);
                detailComp1 = (ItemHeroInfoEquipDetail)GetChildAt(3);
                detailComp2 = (ItemHeroInfoEquipDetail)GetChildAt(4);
                equipList = (GList)GetChildAt(7);
                putOnAllBtn = (GButton)GetChildAt(8);
                takeOffAllBtn = (GButton)GetChildAt(9);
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
    public static pageHeroInfoEquip create(string subModelName = pageHeroInfoEquip.KEYS.none)
    {
        string uuid = pageHeroInfoEquip.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[pageHeroInfoEquip.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as pageHeroInfoEquip;
    }

}

public partial class pageHeroInfoEquipLogic : ItemLogic
{

    /** 模块类型从定义 */
    public pageHeroInfoEquip model => (pageHeroInfoEquip) _model;

    public pageHeroInfoEquipLogic(string subModelName = "none"):base("pageHeroInfoEquip",subModelName)
    {
    }

}