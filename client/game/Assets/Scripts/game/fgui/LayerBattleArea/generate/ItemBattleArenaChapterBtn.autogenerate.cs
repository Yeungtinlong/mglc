/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemBattleArenaChapterBtn : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://vimqab4ghee6z" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemBattleArenaChapterBtn(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemBattleArenaChapterBtnLogic logic => (ItemBattleArenaChapterBtnLogic) _logic;

    public ItemEffectObj effectComp;
    public ItemRedPoint redPoint;

    public ItemBattleArenaChapterBtn(string subName) : base(subName)
    {
        _logic = new ItemBattleArenaChapterBtnLogic(subName);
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
                effectComp = (ItemEffectObj)GetChildAt(0);
                redPoint = (ItemRedPoint)GetChildAt(3);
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
    public static ItemBattleArenaChapterBtn create(string subModelName = ItemBattleArenaChapterBtn.KEYS.none)
    {
        string uuid = ItemBattleArenaChapterBtn.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemBattleArenaChapterBtn.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemBattleArenaChapterBtn;
    }

}

public partial class ItemBattleArenaChapterBtnLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemBattleArenaChapterBtn model => (ItemBattleArenaChapterBtn) _model;

    public ItemBattleArenaChapterBtnLogic(string subModelName = "none"):base("ItemBattleArenaChapterBtn",subModelName)
    {
    }

}