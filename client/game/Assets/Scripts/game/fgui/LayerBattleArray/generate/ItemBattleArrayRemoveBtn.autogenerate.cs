/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemBattleArrayRemoveBtn : BaseButtonModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://faymebabqegm9" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemBattleArrayRemoveBtn(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemBattleArrayRemoveBtnLogic logic => (ItemBattleArrayRemoveBtnLogic) _logic;

    public FGUITextField placeLb;

    public ItemBattleArrayRemoveBtn(string subName) : base(subName)
    {
        _logic = new ItemBattleArrayRemoveBtnLogic(subName);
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
                placeLb = (FGUITextField)GetChildAt(1);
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
    public static ItemBattleArrayRemoveBtn create(string subModelName = ItemBattleArrayRemoveBtn.KEYS.none)
    {
        string uuid = ItemBattleArrayRemoveBtn.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemBattleArrayRemoveBtn.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemBattleArrayRemoveBtn;
    }

}

public partial class ItemBattleArrayRemoveBtnLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemBattleArrayRemoveBtn model => (ItemBattleArrayRemoveBtn) _model;

    public ItemBattleArrayRemoveBtnLogic(string subModelName = "none"):base("ItemBattleArrayRemoveBtn",subModelName)
    {
    }

}