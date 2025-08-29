/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemHeroInfo : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://9647a42kbo8xeaaa61" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemHeroInfo(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemHeroInfoLogic logic => (ItemHeroInfoLogic) _logic;

    public FGUITextField lvLb;
    public FGUITextField nameLb;
    public FGUITextField hpLb;
    public FGUITextField atkLb;
    public FGUITextField defLb;
    public FGUITextField speedLb;
    public FGUITextField critLb;
    public ItemSpineAnim heroAnim;
    public ItemEffectObj effectObj;
    public GImage expProgress;
    public ItemRedPoint redPoint;
    public FGUITextField expLb;

    public ItemHeroInfo(string subName) : base(subName)
    {
        _logic = new ItemHeroInfoLogic(subName);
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
                lvLb = (FGUITextField)GetChildAt(3);
                nameLb = (FGUITextField)GetChildAt(4);
                hpLb = (FGUITextField)GetChildAt(16);
                atkLb = (FGUITextField)GetChildAt(17);
                defLb = (FGUITextField)GetChildAt(18);
                speedLb = (FGUITextField)GetChildAt(19);
                critLb = (FGUITextField)GetChildAt(20);
                heroAnim = (ItemSpineAnim)GetChildAt(21);
                effectObj = (ItemEffectObj)GetChildAt(23);
                expProgress = (GImage)GetChildAt(25);
                redPoint = (ItemRedPoint)GetChildAt(26);
                expLb = (FGUITextField)GetChildAt(27);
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
    public static ItemHeroInfo create(string subModelName = ItemHeroInfo.KEYS.none)
    {
        string uuid = ItemHeroInfo.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemHeroInfo.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemHeroInfo;
    }

}

public partial class ItemHeroInfoLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemHeroInfo model => (ItemHeroInfo) _model;

    public ItemHeroInfoLogic(string subModelName = "none"):base("ItemHeroInfo",subModelName)
    {
    }

}