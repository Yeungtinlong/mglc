/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemHeroReplace : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://xjyj6wr7eaue5" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemHeroReplace(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemHeroReplaceLogic logic => (ItemHeroReplaceLogic) _logic;

    public GButton confirmBtn;
    public ItemHeroReplaceHead curHero;
    public ItemHeroReplaceHead replaceHero;

    public ItemHeroReplace(string subName) : base(subName)
    {
        _logic = new ItemHeroReplaceLogic(subName);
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
                confirmBtn = (GButton)GetChildAt(1);
                curHero = (ItemHeroReplaceHead)GetChildAt(3);
                replaceHero = (ItemHeroReplaceHead)GetChildAt(4);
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
    public static ItemHeroReplace create(string subModelName = ItemHeroReplace.KEYS.none)
    {
        string uuid = ItemHeroReplace.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemHeroReplace.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemHeroReplace;
    }

}

public partial class ItemHeroReplaceLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemHeroReplace model => (ItemHeroReplace) _model;

    public ItemHeroReplaceLogic(string subModelName = "none"):base("ItemHeroReplace",subModelName)
    {
    }

}