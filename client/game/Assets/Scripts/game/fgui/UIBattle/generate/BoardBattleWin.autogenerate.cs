/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using UnityEngine;
using ShineEngine;

public class BoardBattleWin : BaseModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://6xofei9fkcus0" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new BoardBattleWin(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public BoardBattleWinLogic logic => (BoardBattleWinLogic) _logic;

    public Controller shareController;
    public GImage star1Img;
    public GImage star2Img;
    public GImage star3Img;
    public FGUITextField statDescLb;
    public ItemBattleDamageRankContent damageRankComp;
    public ItemBattleReward rewardComp;
    public GButton okBtn;
    public ItemShareBtn shareBtn;
    public FGUITextField leftNumLb;
    public GGroup gShare;
    public BoardBattleWin(string subName) : base(subName)
    {
    }

    public override void ConstructFromXML(FairyGUI.Utils.XML xml)
    {
        base.ConstructFromXML(xml);

        try
        {
            if (subName == KEYS.none)
            {
                shareController = GetControllerAt(0);
                star1Img = (GImage)GetChildAt(1);
                star2Img = (GImage)GetChildAt(2);
                star3Img = (GImage)GetChildAt(3);
                statDescLb = (FGUITextField)GetChildAt(4);
                damageRankComp = (ItemBattleDamageRankContent)GetChildAt(6);
                rewardComp = (ItemBattleReward)GetChildAt(7);
                okBtn = (GButton)GetChildAt(8);
                shareBtn = (ItemShareBtn)GetChildAt(9);
                leftNumLb = (FGUITextField)GetChildAt(10);
                gShare = (GGroup)GetChildAt(11);
            }
        }
        catch (Exception e)
        {
            Ctrl.errorLog("[解析FGUI错误] 尝试重新导出fgui到unity项目");
        }
    }
}

public partial class BoardBattleWinData : IShowData
{
    // logic子节点
}

public partial class BoardBattleWinLogic : BaseLogic
{

    /** 模块类型从定义 */
    public BoardBattleWin model => (BoardBattleWin) _model;
    /** 显示模块数据从定义 */
    public BoardBattleWinData showData
    {
        get => (BoardBattleWinData)_showData;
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

    public BoardBattleWinLogic(string subModelName = "none", string name = "BoardBattleWinLogic"):base(name,subModelName)
    {
        bindChilds();
    }

    private void bindChilds()
    {
    }

    /** 绑定模块名字函数 */
    public override string getModelName()
    {
        return "BoardBattleWin";
    }

    /** 获取UUID */
    public override string getModelUUID()
    {
        return BoardBattleWin.KEYS.uuidDict[this.subModelName];
    }

    /** 获取类型 */
    public override int getViewType()
    {
        return 4;
    }

    /** 资源所在包FGUI资源包名 */
    public override string getPackageName()
    {
        return "UIBattle";
    }

    /** 静态方法 - 构建默认数据 */
    public static BoardBattleWinData newData()
    {
        BoardBattleWinData showData = new BoardBattleWinData();
        return showData;
    }

    /** 构建默认数据 */
    public override IShowData getData()
    {
        return newData();
    }

    /** 显示界面调用接口 */
    public static int show(string modelName, BoardBattleWinData showData = null, Action<bool> showOver = null)
    {
        if (!BoardBattleWin.KEYS.uuidDict.contains(modelName))
        {
            Ctrl.errorLog("[BoardBattleWin] 不存在 子模块 " + modelName);
            return -1;
        }
        if(showData == null)
        {
            showData = newData();
        }
        int serialID = GameC.fgui.addView(new BoardBattleWinLogic(modelName), showData, showOver);
        serialIDDict[serialID] = serialID;
        return serialID;
    }

    /** 显示界面调用接口 */
    public static int show(BoardBattleWinData showData = null, Action<bool> showOver = null)
    {
        return show( BoardBattleWin.KEYS.none ,showData, showOver);
    }

    /** 带有加载完成的回调 */
    public static int show(Action<bool> showOver)
    {
        return show( BoardBattleWin.KEYS.none ,null, showOver);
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