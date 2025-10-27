/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemResEnergyAdd : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://qqeb7ivjrdoxoy1ol0" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemResEnergyAdd(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemResEnergyAddLogic logic => (ItemResEnergyAddLogic) _logic;

    public ItemResNew resComp;
    public GButton addBtn;
    public FGUITextField timeLb;

    public ItemResEnergyAdd(string subName) : base(subName)
    {
        _logic = new ItemResEnergyAddLogic(subName);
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
                resComp = (ItemResNew)GetChildAt(0);
                addBtn = (GButton)GetChildAt(1);
                timeLb = (FGUITextField)GetChildAt(2);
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
    public static ItemResEnergyAdd create(string subModelName = ItemResEnergyAdd.KEYS.none)
    {
        string uuid = ItemResEnergyAdd.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemResEnergyAdd.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemResEnergyAdd;
    }

}

public partial class ItemResEnergyAddLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemResEnergyAdd model => (ItemResEnergyAdd) _model;

    public ItemResEnergyAddLogic(string subModelName = "none"):base("ItemResEnergyAdd",subModelName)
    {
    }

}