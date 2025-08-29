/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using UnityEngine;
using ShineEngine;

public class LayerBattleArea : BaseModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://vimqab4gqsdh0" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new LayerBattleArea(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public LayerBattleAreaLogic logic => (LayerBattleAreaLogic) _logic;

    public Controller fingerAinController;
    public FGUILoader areaLoader;
    public GLabel titleComp;
    public FGUITextField nameLb;
    public GButton backBtn;
    public GButton battleBtn;
    public ItemBattleAreaBoxBtn boxComp;
    public FGUITextField timeLb;
    public ItemBattleArenaChapterBtn chapterBtn;
    public ItemSpineAnim fingerAniComp;
    public LayerBattleArea(string subName) : base(subName)
    {
    }

    public override void ConstructFromXML(FairyGUI.Utils.XML xml)
    {
        base.ConstructFromXML(xml);

        try
        {
            if (subName == KEYS.none)
            {
                fingerAinController = GetControllerAt(0);
                areaLoader = (FGUILoader)GetChildAt(0);
                titleComp = (GLabel)GetChildAt(1);
                nameLb = (FGUITextField)GetChildAt(2);
                backBtn = (GButton)GetChildAt(3);
                battleBtn = (GButton)GetChildAt(4);
                boxComp = (ItemBattleAreaBoxBtn)GetChildAt(6);
                timeLb = (FGUITextField)GetChildAt(9);
                chapterBtn = (ItemBattleArenaChapterBtn)GetChildAt(11);
                fingerAniComp = (ItemSpineAnim)GetChildAt(12);
            }
        }
        catch (Exception e)
        {
            Ctrl.errorLog("[解析FGUI错误] 尝试重新导出fgui到unity项目");
        }
    }
}

public partial class LayerBattleAreaData : IShowData
{
    // logic子节点
}

public partial class LayerBattleAreaLogic : BaseLogic
{

    /** 模块类型从定义 */
    public LayerBattleArea model => (LayerBattleArea) _model;
    /** 显示模块数据从定义 */
    public LayerBattleAreaData showData
    {
        get => (LayerBattleAreaData)_showData;
        set
        {
            _showData = value;
            if (state == EnumUIState.idle || state is >= EnumUIState.loaded and < EnumUIState.idle && !config.isLateRefreshData)
            {
                onRefreshData();
            }
        }
    }

    // logic子节点

    /** 记录当前类型显示的所有弹窗serialid */
    private static IntIntMap serialIDDict = new IntIntMap();

    /** 获取弹窗数量 */
    public static int getViewCount()
    {
        return serialIDDict.length();
    }

    public LayerBattleAreaLogic(string subModelName = "none", string name = "LayerBattleAreaLogic"):base(name,subModelName)
    {
        bindChilds();
    }

    private void bindChilds()
    {
    }

    /** 绑定模块名字函数 */
    public override string getModelName()
    {
        return "LayerBattleArea";
    }

    /** 获取UUID */
    public override string getModelUUID()
    {
        return LayerBattleArea.KEYS.uuidDict[this.subModelName];
    }

    /** 获取类型 */
    public override int getViewType()
    {
        return 2;
    }

    /** 资源所在包FGUI资源包名 */
    public override string getPackageName()
    {
        return "LayerBattleArea";
    }

    /** 静态方法 - 构建默认数据 */
    public static LayerBattleAreaData newData()
    {
        LayerBattleAreaData showData = new LayerBattleAreaData();
        return showData;
    }

    /** 构建默认数据 */
    public override IShowData getData()
    {
        return newData();
    }

    /** 显示界面调用接口 */
    public static int show(string modelName, LayerBattleAreaData showData = null, Action<bool> showOver = null)
    {
        if (!LayerBattleArea.KEYS.uuidDict.contains(modelName))
        {
            Ctrl.errorLog("[LayerBattleArea] 不存在 子模块 " + modelName);
            return -1;
        }
        if(showData == null)
        {
            showData = newData();
        }
        int serialID = GameC.fgui.addView(new LayerBattleAreaLogic(modelName), showData, showOver);
        serialIDDict[serialID] = serialID;
        return serialID;
    }

    /** 显示界面调用接口 */
    public static int show(LayerBattleAreaData showData = null, Action<bool> showOver = null)
    {
        return show( LayerBattleArea.KEYS.none ,showData, showOver);
    }

    /** 带有加载完成的回调 */
    public static int show(Action<bool> showOver)
    {
        return show( LayerBattleArea.KEYS.none ,null, showOver);
    }

    /** 移除界面调用接口 -1表示移除所有当前类型ui */
    public static void dispose(int serialID = -1)
    {
        if (serialID == -1)
        {
            int[] arr = serialIDDict.getKeys();
            for (int index = 0; index < arr.Length; index++)
            {
                GameC.fgui.removeView(arr[index]);
            }
            serialIDDict.clear();
        }
        else
        {
            GameC.fgui.removeView(serialID);
            serialIDDict.remove(serialID);
        }
    }
}