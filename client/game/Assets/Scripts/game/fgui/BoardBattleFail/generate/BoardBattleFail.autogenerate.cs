/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using UnityEngine;
using ShineEngine;

public class BoardBattleFail : BaseModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://rv6koeyupy2m3" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new BoardBattleFail(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public BoardBattleFailLogic logic => (BoardBattleFailLogic) _logic;

    public Controller typeControl;
    public ItemEffectObj bottomEffectObj;
    public ItemBattlefail itemBg;
    public ItemEffectObj topEffectObj;
    public GList heroList;
    public GButton backBtn;
    public GButton goBtn;
    public GGroup gInfo;
    public GList rewardList;
    public ItemAdBtn adBtn;
    public FGUITextField adCountLb;
    public GGroup gAd;
    public Transition showAni;
    public BoardBattleFail(string subName) : base(subName)
    {
    }

    public override void ConstructFromXML(FairyGUI.Utils.XML xml)
    {
        base.ConstructFromXML(xml);

        try
        {
            if (subName == KEYS.none)
            {
                typeControl = GetControllerAt(0);
                bottomEffectObj = (ItemEffectObj)GetChildAt(0);
                itemBg = (ItemBattlefail)GetChildAt(1);
                topEffectObj = (ItemEffectObj)GetChildAt(2);
                heroList = (GList)GetChildAt(3);
                backBtn = (GButton)GetChildAt(4);
                goBtn = (GButton)GetChildAt(5);
                gInfo = (GGroup)GetChildAt(12);
                rewardList = (GList)GetChildAt(13);
                adBtn = (ItemAdBtn)GetChildAt(14);
                adCountLb = (FGUITextField)GetChildAt(15);
                gAd = (GGroup)GetChildAt(16);
                showAni = GetTransitionAt(0);
            }
        }
        catch (Exception e)
        {
            Ctrl.errorLog("[解析FGUI错误] 尝试重新导出fgui到unity项目");
        }
    }
}

public partial class BoardBattleFailData : IShowData
{
    // logic子节点
}

public partial class BoardBattleFailLogic : BaseLogic
{

    /** 模块类型从定义 */
    public BoardBattleFail model => (BoardBattleFail) _model;
    /** 显示模块数据从定义 */
    public BoardBattleFailData showData
    {
        get => (BoardBattleFailData)_showData;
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

    public BoardBattleFailLogic(string subModelName = "none", string name = "BoardBattleFailLogic"):base(name,subModelName)
    {
        bindChilds();
    }

    private void bindChilds()
    {
    }

    /** 绑定模块名字函数 */
    public override string getModelName()
    {
        return "BoardBattleFail";
    }

    /** 获取UUID */
    public override string getModelUUID()
    {
        return BoardBattleFail.KEYS.uuidDict[this.subModelName];
    }

    /** 获取类型 */
    public override int getViewType()
    {
        return 4;
    }

    /** 资源所在包FGUI资源包名 */
    public override string getPackageName()
    {
        return "BoardBattleFail";
    }

    /** 静态方法 - 构建默认数据 */
    public static BoardBattleFailData newData()
    {
        BoardBattleFailData showData = new BoardBattleFailData();
        return showData;
    }

    /** 构建默认数据 */
    public override IShowData getData()
    {
        return newData();
    }

    /** 显示界面调用接口 */
    public static int show(string modelName, BoardBattleFailData showData = null, Action<bool> showOver = null)
    {
        if (!BoardBattleFail.KEYS.uuidDict.contains(modelName))
        {
            Ctrl.errorLog("[BoardBattleFail] 不存在 子模块 " + modelName);
            return -1;
        }
        if(showData == null)
        {
            showData = newData();
        }
        int serialID = GameC.fgui.addView(new BoardBattleFailLogic(modelName), showData, showOver);
        serialIDDict[serialID] = serialID;
        return serialID;
    }

    /** 显示界面调用接口 */
    public static int show(BoardBattleFailData showData = null, Action<bool> showOver = null)
    {
        return show( BoardBattleFail.KEYS.none ,showData, showOver);
    }

    /** 带有加载完成的回调 */
    public static int show(Action<bool> showOver)
    {
        return show( BoardBattleFail.KEYS.none ,null, showOver);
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