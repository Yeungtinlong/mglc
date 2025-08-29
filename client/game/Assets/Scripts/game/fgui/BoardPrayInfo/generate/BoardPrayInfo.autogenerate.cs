/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using UnityEngine;
using ShineEngine;

public class BoardPrayInfo : BaseModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://4axj1l3zgafv0" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new BoardPrayInfo(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public BoardPrayInfoLogic logic => (BoardPrayInfoLogic) _logic;

    public ItemMask maskImg;
    public ItemRune itemRune;
    public GGraph bornPos;
    public FGUITextField continueTip;
    public Transition enter;
    public BoardPrayInfo(string subName) : base(subName)
    {
    }

    public override void ConstructFromXML(FairyGUI.Utils.XML xml)
    {
        base.ConstructFromXML(xml);

        try
        {
            if (subName == KEYS.none)
            {
                maskImg = (ItemMask)GetChildAt(0);
                itemRune = (ItemRune)GetChildAt(1);
                bornPos = (GGraph)GetChildAt(2);
                continueTip = (FGUITextField)GetChildAt(3);
                enter = GetTransitionAt(0);
            }
        }
        catch (Exception e)
        {
            Ctrl.errorLog("[解析FGUI错误] 尝试重新导出fgui到unity项目");
        }
    }
}

public partial class BoardPrayInfoData : IShowData
{
    // logic子节点
}

public partial class BoardPrayInfoLogic : BaseLogic
{

    /** 模块类型从定义 */
    public BoardPrayInfo model => (BoardPrayInfo) _model;
    /** 显示模块数据从定义 */
    public BoardPrayInfoData showData
    {
        get => (BoardPrayInfoData)_showData;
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

    public BoardPrayInfoLogic(string subModelName = "none", string name = "BoardPrayInfoLogic"):base(name,subModelName)
    {
        bindChilds();
    }

    private void bindChilds()
    {
    }

    /** 绑定模块名字函数 */
    public override string getModelName()
    {
        return "BoardPrayInfo";
    }

    /** 获取UUID */
    public override string getModelUUID()
    {
        return BoardPrayInfo.KEYS.uuidDict[this.subModelName];
    }

    /** 获取类型 */
    public override int getViewType()
    {
        return 4;
    }

    /** 资源所在包FGUI资源包名 */
    public override string getPackageName()
    {
        return "BoardPrayInfo";
    }

    /** 静态方法 - 构建默认数据 */
    public static BoardPrayInfoData newData()
    {
        BoardPrayInfoData showData = new BoardPrayInfoData();
        return showData;
    }

    /** 构建默认数据 */
    public override IShowData getData()
    {
        return newData();
    }

    /** 显示界面调用接口 */
    public static int show(string modelName, BoardPrayInfoData showData = null, Action<bool> showOver = null)
    {
        if (!BoardPrayInfo.KEYS.uuidDict.contains(modelName))
        {
            Ctrl.errorLog("[BoardPrayInfo] 不存在 子模块 " + modelName);
            return -1;
        }
        if(showData == null)
        {
            showData = newData();
        }
        int serialID = GameC.fgui.addView(new BoardPrayInfoLogic(modelName), showData, showOver);
        serialIDDict[serialID] = serialID;
        return serialID;
    }

    /** 显示界面调用接口 */
    public static int show(BoardPrayInfoData showData = null, Action<bool> showOver = null)
    {
        return show( BoardPrayInfo.KEYS.none ,showData, showOver);
    }

    /** 带有加载完成的回调 */
    public static int show(Action<bool> showOver)
    {
        return show( BoardPrayInfo.KEYS.none ,null, showOver);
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