/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemSelectCardPutContent : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://6xofei9ftyyi24" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemSelectCardPutContent(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemSelectCardPutContentLogic logic => (ItemSelectCardPutContentLogic) _logic;

    public ItemCardReselectBtn reselectBtn;

    public ItemSelectCardPutContent(string subName) : base(subName)
    {
        _logic = new ItemSelectCardPutContentLogic(subName);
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
                reselectBtn = (ItemCardReselectBtn)GetChildAt(0);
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
    public static ItemSelectCardPutContent create(string subModelName = ItemSelectCardPutContent.KEYS.none)
    {
        string uuid = ItemSelectCardPutContent.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemSelectCardPutContent.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemSelectCardPutContent;
    }

}

public partial class ItemSelectCardPutContentLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemSelectCardPutContent model => (ItemSelectCardPutContent) _model;

    public ItemSelectCardPutContentLogic(string subModelName = "none"):base("ItemSelectCardPutContent",subModelName)
    {
    }

}