/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemMusicSlider : BaseSliderModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://dfzqnw6gi2upc" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemMusicSlider(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemMusicSliderLogic logic => (ItemMusicSliderLogic) _logic;

    public GImage bar1;
    public GImage grayTip;

    public ItemMusicSlider(string subName) : base(subName)
    {
        _logic = new ItemMusicSliderLogic(subName);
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
                bar1 = (GImage)GetChildAt(2);
                grayTip = (GImage)GetChildAt(4);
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
    public static ItemMusicSlider create(string subModelName = ItemMusicSlider.KEYS.none)
    {
        string uuid = ItemMusicSlider.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemMusicSlider.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemMusicSlider;
    }

}

public partial class ItemMusicSliderLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemMusicSlider model => (ItemMusicSlider) _model;

    public ItemMusicSliderLogic(string subModelName = "none"):base("ItemMusicSlider",subModelName)
    {
    }

}