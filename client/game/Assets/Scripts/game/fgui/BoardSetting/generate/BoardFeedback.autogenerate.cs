/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using UnityEngine;
using ShineEngine;

public class BoardFeedback : BaseModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://5oh1n2eudymle" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new BoardFeedback(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public BoardFeedbackLogic logic => (BoardFeedbackLogic) _logic;

    public GButton closeBtn;
    public FGUITextField titleLb;
    public FGUITextField feedbackLb;
    public GTextInput descLb;
    public GButton submitBtn;
    public GButton xjxcBtn;
    public GButton sjdsBtn;
    public GButton yxksBtn;
    public GButton wfkggBtn;
    public BoardFeedback(string subName) : base(subName)
    {
    }

    public override void ConstructFromXML(FairyGUI.Utils.XML xml)
    {
        base.ConstructFromXML(xml);

        try
        {
            if (subName == KEYS.none)
            {
                closeBtn = (GButton)GetChildAt(2);
                titleLb = (FGUITextField)GetChildAt(3);
                feedbackLb = (FGUITextField)GetChildAt(6);
                descLb = (GTextInput)GetChildAt(7);
                submitBtn = (GButton)GetChildAt(8);
                xjxcBtn = (GButton)GetChildAt(9);
                sjdsBtn = (GButton)GetChildAt(10);
                yxksBtn = (GButton)GetChildAt(11);
                wfkggBtn = (GButton)GetChildAt(12);
            }
        }
        catch (Exception e)
        {
            Ctrl.errorLog("[解析FGUI错误] 尝试重新导出fgui到unity项目");
        }
    }
}

public partial class BoardFeedbackData : IShowData
{
    // logic子节点
}

public partial class BoardFeedbackLogic : BaseLogic
{

    /** 模块类型从定义 */
    public BoardFeedback model => (BoardFeedback) _model;
    /** 显示模块数据从定义 */
    public BoardFeedbackData showData
    {
        get => (BoardFeedbackData)_showData;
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

    public BoardFeedbackLogic(string subModelName = "none", string name = "BoardFeedbackLogic"):base(name,subModelName)
    {
        bindChilds();
    }

    private void bindChilds()
    {
    }

    /** 绑定模块名字函数 */
    public override string getModelName()
    {
        return "BoardFeedback";
    }

    /** 获取UUID */
    public override string getModelUUID()
    {
        return BoardFeedback.KEYS.uuidDict[this.subModelName];
    }

    /** 获取类型 */
    public override int getViewType()
    {
        return 4;
    }

    /** 资源所在包FGUI资源包名 */
    public override string getPackageName()
    {
        return "BoardSetting";
    }

    /** 静态方法 - 构建默认数据 */
    public static BoardFeedbackData newData()
    {
        BoardFeedbackData showData = new BoardFeedbackData();
        return showData;
    }

    /** 构建默认数据 */
    public override IShowData getData()
    {
        return newData();
    }

    /** 显示界面调用接口 */
    public static int show(string modelName, BoardFeedbackData showData = null, Action<bool> showOver = null)
    {
        if (!BoardFeedback.KEYS.uuidDict.contains(modelName))
        {
            Ctrl.errorLog("[BoardFeedback] 不存在 子模块 " + modelName);
            return -1;
        }
        if(showData == null)
        {
            showData = newData();
        }
        int serialID = GameC.fgui.addView(new BoardFeedbackLogic(modelName), showData, showOver);
        serialIDDict[serialID] = serialID;
        return serialID;
    }

    /** 显示界面调用接口 */
    public static int show(BoardFeedbackData showData = null, Action<bool> showOver = null)
    {
        return show( BoardFeedback.KEYS.none ,showData, showOver);
    }

    /** 带有加载完成的回调 */
    public static int show(Action<bool> showOver)
    {
        return show( BoardFeedback.KEYS.none ,null, showOver);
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