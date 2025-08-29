/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemSoundSlider : BaseSliderModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://dfzqnw6gi2upe" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemSoundSlider(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemSoundSliderLogic logic => (ItemSoundSliderLogic) _logic;

    public GImage bar1;
    public GImage grayTip;

    public ItemSoundSlider(string subName) : base(subName)
    {
        _logic = new ItemSoundSliderLogic(subName);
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
    public static ItemSoundSlider create(string subModelName = ItemSoundSlider.KEYS.none)
    {
        string uuid = ItemSoundSlider.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemSoundSlider.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemSoundSlider;
    }

}

public partial class ItemSoundSliderLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemSoundSlider model => (ItemSoundSlider) _model;

    public ItemSoundSliderLogic(string subModelName = "none"):base("ItemSoundSlider",subModelName)
    {
    }

}