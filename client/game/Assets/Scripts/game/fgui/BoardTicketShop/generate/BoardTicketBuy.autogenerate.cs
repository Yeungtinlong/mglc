/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using UnityEngine;
using ShineEngine;

public class BoardTicketBuy : BaseModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://uffsyas7k7ei6" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new BoardTicketBuy(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public BoardTicketBuyLogic logic => (BoardTicketBuyLogic) _logic;

    public Controller btnController;
    public GButton closeBtn;
    public FGUITextField titleLb;
    public FGUILoader iconLoader;
    public FGUITextField numLb;
    public ItemShareBtn shareBtn;
    public ItemDiamondBuyBtn diamondBtn;
    public ItemAdBuyBtn adBtn;
    public ItemOverBuyBtn overBtn;
    public FGUITextField descLb;
    public BoardTicketBuy(string subName) : base(subName)
    {
    }

    public override void ConstructFromXML(FairyGUI.Utils.XML xml)
    {
        base.ConstructFromXML(xml);

        try
        {
            if (subName == KEYS.none)
            {
                btnController = GetControllerAt(0);
                closeBtn = (GButton)GetChildAt(2);
                titleLb = (FGUITextField)GetChildAt(3);
                iconLoader = (FGUILoader)GetChildAt(5);
                numLb = (FGUITextField)GetChildAt(6);
                shareBtn = (ItemShareBtn)GetChildAt(7);
                diamondBtn = (ItemDiamondBuyBtn)GetChildAt(8);
                adBtn = (ItemAdBuyBtn)GetChildAt(9);
                overBtn = (ItemOverBuyBtn)GetChildAt(10);
                descLb = (FGUITextField)GetChildAt(11);
            }
        }
        catch (Exception e)
        {
            Ctrl.errorLog("[解析FGUI错误] 尝试重新导出fgui到unity项目");
        }
    }
}

public partial class BoardTicketBuyData : IShowData
{
    // logic子节点
}

public partial class BoardTicketBuyLogic : BaseLogic
{

    /** 模块类型从定义 */
    public BoardTicketBuy model => (BoardTicketBuy) _model;
    /** 显示模块数据从定义 */
    public BoardTicketBuyData showData
    {
        get => (BoardTicketBuyData)_showData;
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

    public BoardTicketBuyLogic(string subModelName = "none", string name = "BoardTicketBuyLogic"):base(name,subModelName)
    {
        bindChilds();
    }

    private void bindChilds()
    {
    }

    /** 绑定模块名字函数 */
    public override string getModelName()
    {
        return "BoardTicketBuy";
    }

    /** 获取UUID */
    public override string getModelUUID()
    {
        return BoardTicketBuy.KEYS.uuidDict[this.subModelName];
    }

    /** 获取类型 */
    public override int getViewType()
    {
        return 4;
    }

    /** 资源所在包FGUI资源包名 */
    public override string getPackageName()
    {
        return "BoardTicketShop";
    }

    /** 静态方法 - 构建默认数据 */
    public static BoardTicketBuyData newData()
    {
        BoardTicketBuyData showData = new BoardTicketBuyData();
        return showData;
    }

    /** 构建默认数据 */
    public override IShowData getData()
    {
        return newData();
    }

    /** 显示界面调用接口 */
    public static int show(string modelName, BoardTicketBuyData showData = null, Action<bool> showOver = null)
    {
        if (!BoardTicketBuy.KEYS.uuidDict.contains(modelName))
        {
            Ctrl.errorLog("[BoardTicketBuy] 不存在 子模块 " + modelName);
            return -1;
        }
        if(showData == null)
        {
            showData = newData();
        }
        int serialID = GameC.fgui.addView(new BoardTicketBuyLogic(modelName), showData, showOver);
        serialIDDict[serialID] = serialID;
        return serialID;
    }

    /** 显示界面调用接口 */
    public static int show(BoardTicketBuyData showData = null, Action<bool> showOver = null)
    {
        return show( BoardTicketBuy.KEYS.none ,showData, showOver);
    }

    /** 带有加载完成的回调 */
    public static int show(Action<bool> showOver)
    {
        return show( BoardTicketBuy.KEYS.none ,null, showOver);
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