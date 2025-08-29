/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using UnityEngine;
using ShineEngine;

public class BoardPrayItem : BaseModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://c33t67kipdli0" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new BoardPrayItem(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public BoardPrayItemLogic logic => (BoardPrayItemLogic) _logic;

    public FGUILoader quaLoader;
    public FGUILoader resLoader;
    public FGUITextField nameLb;
    public FGUITextField desLb;
    public FGUITextField numLb;
    public BoardPrayItem(string subName) : base(subName)
    {
    }

    public override void ConstructFromXML(FairyGUI.Utils.XML xml)
    {
        base.ConstructFromXML(xml);

        try
        {
            if (subName == KEYS.none)
            {
                quaLoader = (FGUILoader)GetChildAt(1);
                resLoader = (FGUILoader)GetChildAt(2);
                nameLb = (FGUITextField)GetChildAt(3);
                desLb = (FGUITextField)GetChildAt(4);
                numLb = (FGUITextField)GetChildAt(6);
            }
        }
        catch (Exception e)
        {
            Ctrl.errorLog("[解析FGUI错误] 尝试重新导出fgui到unity项目");
        }
    }
}

public partial class BoardPrayItemData : IShowData
{
    // logic子节点
}

public partial class BoardPrayItemLogic : BaseLogic
{

    /** 模块类型从定义 */
    public BoardPrayItem model => (BoardPrayItem) _model;
    /** 显示模块数据从定义 */
    public BoardPrayItemData showData
    {
        get => (BoardPrayItemData)_showData;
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

    public BoardPrayItemLogic(string subModelName = "none", string name = "BoardPrayItemLogic"):base(name,subModelName)
    {
        bindChilds();
    }

    private void bindChilds()
    {
    }

    /** 绑定模块名字函数 */
    public override string getModelName()
    {
        return "BoardPrayItem";
    }

    /** 获取UUID */
    public override string getModelUUID()
    {
        return BoardPrayItem.KEYS.uuidDict[this.subModelName];
    }

    /** 获取类型 */
    public override int getViewType()
    {
        return 4;
    }

    /** 资源所在包FGUI资源包名 */
    public override string getPackageName()
    {
        return "BoardPrayItem";
    }

    /** 静态方法 - 构建默认数据 */
    public static BoardPrayItemData newData()
    {
        BoardPrayItemData showData = new BoardPrayItemData();
        return showData;
    }

    /** 构建默认数据 */
    public override IShowData getData()
    {
        return newData();
    }

    /** 显示界面调用接口 */
    public static int show(string modelName, BoardPrayItemData showData = null, Action<bool> showOver = null)
    {
        if (!BoardPrayItem.KEYS.uuidDict.contains(modelName))
        {
            Ctrl.errorLog("[BoardPrayItem] 不存在 子模块 " + modelName);
            return -1;
        }
        if(showData == null)
        {
            showData = newData();
        }
        int serialID = GameC.fgui.addView(new BoardPrayItemLogic(modelName), showData, showOver);
        serialIDDict[serialID] = serialID;
        return serialID;
    }

    /** 显示界面调用接口 */
    public static int show(BoardPrayItemData showData = null, Action<bool> showOver = null)
    {
        return show( BoardPrayItem.KEYS.none ,showData, showOver);
    }

    /** 带有加载完成的回调 */
    public static int show(Action<bool> showOver)
    {
        return show( BoardPrayItem.KEYS.none ,null, showOver);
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