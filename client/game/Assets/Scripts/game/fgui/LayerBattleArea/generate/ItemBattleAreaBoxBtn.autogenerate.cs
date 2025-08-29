/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemBattleAreaBoxBtn : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://vimqab4gu93ty" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemBattleAreaBoxBtn(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemBattleAreaBoxBtnLogic logic => (ItemBattleAreaBoxBtnLogic) _logic;

    public Controller boxAniController;
    public ItemSpineAnim boxAniComp;
    public GImage proImg;
    public FGUITextField timeLb;
    public ItemRedPoint redPoint;

    public ItemBattleAreaBoxBtn(string subName) : base(subName)
    {
        _logic = new ItemBattleAreaBoxBtnLogic(subName);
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
                boxAniController = GetControllerAt(0);
                boxAniComp = (ItemSpineAnim)GetChildAt(1);
                proImg = (GImage)GetChildAt(2);
                timeLb = (FGUITextField)GetChildAt(4);
                redPoint = (ItemRedPoint)GetChildAt(5);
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
    public static ItemBattleAreaBoxBtn create(string subModelName = ItemBattleAreaBoxBtn.KEYS.none)
    {
        string uuid = ItemBattleAreaBoxBtn.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemBattleAreaBoxBtn.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemBattleAreaBoxBtn;
    }

}

public partial class ItemBattleAreaBoxBtnLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemBattleAreaBoxBtn model => (ItemBattleAreaBoxBtn) _model;

    public ItemBattleAreaBoxBtnLogic(string subModelName = "none"):base("ItemBattleAreaBoxBtn",subModelName)
    {
    }

}