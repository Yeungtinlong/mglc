/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using UnityEngine;
using ShineEngine;

public class BoardBattleEventSelect : BaseModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://7du4ub9hidb36" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new BoardBattleEventSelect(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public BoardBattleEventSelectLogic logic => (BoardBattleEventSelectLogic) _logic;

    public GList selectList;
    public ItemAdBtn adBtn;
    public FGUITextField adCountLb;
    public GGroup gAd;
    public BoardBattleEventSelect(string subName) : base(subName)
    {
    }

    public override void ConstructFromXML(FairyGUI.Utils.XML xml)
    {
        base.ConstructFromXML(xml);

        try
        {
            if (subName == KEYS.none)
            {
                selectList = (GList)GetChildAt(1);
                adBtn = (ItemAdBtn)GetChildAt(2);
                adCountLb = (FGUITextField)GetChildAt(3);
                gAd = (GGroup)GetChildAt(4);
            }
        }
        catch (Exception e)
        {
            Ctrl.errorLog("[解析FGUI错误] 尝试重新导出fgui到unity项目");
        }
    }
}

public partial class BoardBattleEventSelectData : IShowData
{
    // logic子节点
}

public partial class BoardBattleEventSelectLogic : BaseLogic
{

    /** 模块类型从定义 */
    public BoardBattleEventSelect model => (BoardBattleEventSelect) _model;
    /** 显示模块数据从定义 */
    public BoardBattleEventSelectData showData
    {
        get => (BoardBattleEventSelectData)_showData;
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

    public BoardBattleEventSelectLogic(string subModelName = "none", string name = "BoardBattleEventSelectLogic"):base(name,subModelName)
    {
        bindChilds();
    }

    private void bindChilds()
    {
    }

    /** 绑定模块名字函数 */
    public override string getModelName()
    {
        return "BoardBattleEventSelect";
    }

    /** 获取UUID */
    public override string getModelUUID()
    {
        return BoardBattleEventSelect.KEYS.uuidDict[this.subModelName];
    }

    /** 获取类型 */
    public override int getViewType()
    {
        return 4;
    }

    /** 资源所在包FGUI资源包名 */
    public override string getPackageName()
    {
        return "LayerBattle";
    }

    /** 静态方法 - 构建默认数据 */
    public static BoardBattleEventSelectData newData()
    {
        BoardBattleEventSelectData showData = new BoardBattleEventSelectData();
        return showData;
    }

    /** 构建默认数据 */
    public override IShowData getData()
    {
        return newData();
    }

    /** 显示界面调用接口 */
    public static int show(string modelName, BoardBattleEventSelectData showData = null, Action<bool> showOver = null)
    {
        if (!BoardBattleEventSelect.KEYS.uuidDict.contains(modelName))
        {
            Ctrl.errorLog("[BoardBattleEventSelect] 不存在 子模块 " + modelName);
            return -1;
        }
        if(showData == null)
        {
            showData = newData();
        }
        int serialID = GameC.fgui.addView(new BoardBattleEventSelectLogic(modelName), showData, showOver);
        serialIDDict[serialID] = serialID;
        return serialID;
    }

    /** 显示界面调用接口 */
    public static int show(BoardBattleEventSelectData showData = null, Action<bool> showOver = null)
    {
        return show( BoardBattleEventSelect.KEYS.none ,showData, showOver);
    }

    /** 带有加载完成的回调 */
    public static int show(Action<bool> showOver)
    {
        return show( BoardBattleEventSelect.KEYS.none ,null, showOver);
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