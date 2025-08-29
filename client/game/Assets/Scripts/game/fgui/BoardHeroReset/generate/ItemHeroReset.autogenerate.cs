/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemHeroReset : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://xjyj6wr7eaue4" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemHeroReset(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemHeroResetLogic logic => (ItemHeroResetLogic) _logic;

    public GList resList;
    public GButton confirmBtn;

    public ItemHeroReset(string subName) : base(subName)
    {
        _logic = new ItemHeroResetLogic(subName);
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
                resList = (GList)GetChildAt(1);
                confirmBtn = (GButton)GetChildAt(2);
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
    public static ItemHeroReset create(string subModelName = ItemHeroReset.KEYS.none)
    {
        string uuid = ItemHeroReset.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemHeroReset.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemHeroReset;
    }

}

public partial class ItemHeroResetLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemHeroReset model => (ItemHeroReset) _model;

    public ItemHeroResetLogic(string subModelName = "none"):base("ItemHeroReset",subModelName)
    {
    }

}