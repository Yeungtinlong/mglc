/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using UnityEngine;
using ShineEngine;

public class BoardBattleArriveEndStation : BaseModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://6xofei9fkh1l2z" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new BoardBattleArriveEndStation(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public BoardBattleArriveEndStationLogic logic => (BoardBattleArriveEndStationLogic) _logic;

    public FGUITextField desc1Lb;
    public FGUITextField desc2Lb;
    public GImage proImg;
    public GImage bgImg;
    public GGroup gContent;
    public BoardBattleArriveEndStation(string subName) : base(subName)
    {
    }

    public override void ConstructFromXML(FairyGUI.Utils.XML xml)
    {
        base.ConstructFromXML(xml);

        try
        {
            if (subName == KEYS.none)
            {
                desc1Lb = (FGUITextField)GetChildAt(1);
                desc2Lb = (FGUITextField)GetChildAt(2);
                proImg = (GImage)GetChildAt(3);
                bgImg = (GImage)GetChildAt(4);
                gContent = (GGroup)GetChildAt(6);
            }
        }
        catch (Exception e)
        {
            Ctrl.errorLog("[解析FGUI错误] 尝试重新导出fgui到unity项目");
        }
    }
}

public partial class BoardBattleArriveEndStationData : IShowData
{
    // logic子节点
}

public partial class BoardBattleArriveEndStationLogic : BaseLogic
{

    /** 模块类型从定义 */
    public BoardBattleArriveEndStation model => (BoardBattleArriveEndStation) _model;
    /** 显示模块数据从定义 */
    public BoardBattleArriveEndStationData showData
    {
        get => (BoardBattleArriveEndStationData)_showData;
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

    public BoardBattleArriveEndStationLogic(string subModelName = "none", string name = "BoardBattleArriveEndStationLogic"):base(name,subModelName)
    {
        bindChilds();
    }

    private void bindChilds()
    {
    }

    /** 绑定模块名字函数 */
    public override string getModelName()
    {
        return "BoardBattleArriveEndStation";
    }

    /** 获取UUID */
    public override string getModelUUID()
    {
        return BoardBattleArriveEndStation.KEYS.uuidDict[this.subModelName];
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
    public static BoardBattleArriveEndStationData newData()
    {
        BoardBattleArriveEndStationData showData = new BoardBattleArriveEndStationData();
        return showData;
    }

    /** 构建默认数据 */
    public override IShowData getData()
    {
        return newData();
    }

    /** 显示界面调用接口 */
    public static int show(string modelName, BoardBattleArriveEndStationData showData = null, Action<bool> showOver = null)
    {
        if (!BoardBattleArriveEndStation.KEYS.uuidDict.contains(modelName))
        {
            Ctrl.errorLog("[BoardBattleArriveEndStation] 不存在 子模块 " + modelName);
            return -1;
        }
        if(showData == null)
        {
            showData = newData();
        }
        int serialID = GameC.fgui.addView(new BoardBattleArriveEndStationLogic(modelName), showData, showOver);
        serialIDDict[serialID] = serialID;
        return serialID;
    }

    /** 显示界面调用接口 */
    public static int show(BoardBattleArriveEndStationData showData = null, Action<bool> showOver = null)
    {
        return show( BoardBattleArriveEndStation.KEYS.none ,showData, showOver);
    }

    /** 带有加载完成的回调 */
    public static int show(Action<bool> showOver)
    {
        return show( BoardBattleArriveEndStation.KEYS.none ,null, showOver);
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