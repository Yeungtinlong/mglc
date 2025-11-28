/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemChapterLevelBtn : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://jnq181g9rdox7" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemChapterLevelBtn(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemChapterLevelBtnLogic logic => (ItemChapterLevelBtnLogic) _logic;

    public Controller stateController;
    public FGUITextField level1Lb;
    public FGUITextField level2Lb;
    public FGUITextField level3Lb;
    public FGUITextField level4Lb;
    public FGUITextField level5Lb;
    public ItemStar star1Comp;
    public ItemStar star2Comp;
    public ItemStar star3Comp;
    public ItemRedPoint redPointComp;

    public ItemChapterLevelBtn(string subName) : base(subName)
    {
        _logic = new ItemChapterLevelBtnLogic(subName);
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
                stateController = GetControllerAt(0);
                level1Lb = (FGUITextField)GetChildAt(5);
                level2Lb = (FGUITextField)GetChildAt(6);
                level3Lb = (FGUITextField)GetChildAt(7);
                level4Lb = (FGUITextField)GetChildAt(8);
                level5Lb = (FGUITextField)GetChildAt(9);
                star1Comp = (ItemStar)GetChildAt(11);
                star2Comp = (ItemStar)GetChildAt(12);
                star3Comp = (ItemStar)GetChildAt(13);
                redPointComp = (ItemRedPoint)GetChildAt(14);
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
    public static ItemChapterLevelBtn create(string subModelName = ItemChapterLevelBtn.KEYS.none)
    {
        string uuid = ItemChapterLevelBtn.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemChapterLevelBtn.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemChapterLevelBtn;
    }

}

public partial class ItemChapterLevelBtnLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemChapterLevelBtn model => (ItemChapterLevelBtn) _model;

    public ItemChapterLevelBtnLogic(string subModelName = "none"):base("ItemChapterLevelBtn",subModelName)
    {
    }

}