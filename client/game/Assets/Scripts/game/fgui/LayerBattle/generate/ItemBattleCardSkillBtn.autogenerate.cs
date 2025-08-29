/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemBattleCardSkillBtn : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://7du4ub9hjms016" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemBattleCardSkillBtn(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemBattleCardSkillBtnLogic logic => (ItemBattleCardSkillBtnLogic) _logic;

    public Controller stateController;
    public GImage emptyImg;
    public ItemBattleSkillBtn skillComp;
    public GList starList;
    public GGraph posGra;

    public ItemBattleCardSkillBtn(string subName) : base(subName)
    {
        _logic = new ItemBattleCardSkillBtnLogic(subName);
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
                emptyImg = (GImage)GetChildAt(0);
                skillComp = (ItemBattleSkillBtn)GetChildAt(1);
                starList = (GList)GetChildAt(2);
                posGra = (GGraph)GetChildAt(3);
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
    public static ItemBattleCardSkillBtn create(string subModelName = ItemBattleCardSkillBtn.KEYS.none)
    {
        string uuid = ItemBattleCardSkillBtn.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemBattleCardSkillBtn.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemBattleCardSkillBtn;
    }

}

public partial class ItemBattleCardSkillBtnLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemBattleCardSkillBtn model => (ItemBattleCardSkillBtn) _model;

    public ItemBattleCardSkillBtnLogic(string subModelName = "none"):base("ItemBattleCardSkillBtn",subModelName)
    {
    }

}