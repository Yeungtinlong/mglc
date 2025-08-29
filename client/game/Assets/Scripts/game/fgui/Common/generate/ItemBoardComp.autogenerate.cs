/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemBoardComp : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://qqeb7ivjpymf2" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemBoardComp(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemBoardCompLogic logic => (ItemBoardCompLogic) _logic;

    public FGUITextField infoLb;
    public GButton backBtn;

    public ItemBoardComp(string subName) : base(subName)
    {
        _logic = new ItemBoardCompLogic(subName);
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
                infoLb = (FGUITextField)GetChildAt(2);
                backBtn = (GButton)GetChildAt(3);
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
    public static ItemBoardComp create(string subModelName = ItemBoardComp.KEYS.none)
    {
        string uuid = ItemBoardComp.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemBoardComp.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemBoardComp;
    }

}

public partial class ItemBoardCompLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemBoardComp model => (ItemBoardComp) _model;

    public ItemBoardCompLogic(string subModelName = "none"):base("ItemBoardComp",subModelName)
    {
    }

}