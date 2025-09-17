/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using UnityEngine;
using ShineEngine;

public class LayerMain : BaseModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://jnq181g9gaj60" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new LayerMain(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public LayerMainLogic logic => (LayerMainLogic) _logic;

    public ItemResAdd diamondComp;
    public ItemResAdd goldComp;
    public ItemRes adComp;
    public GGroup gResTop1;
    public ItemResEnergyAdd energyComp;
    public ItemRes starComp;
    public GGroup gResTop2;
    public GGroup gTop;
    public GButton rankBtn;
    public GButton settingBtn;
    public GList rightFuncBtnList;
    public GList leftFuncBtnList;
    public ItemMainArrow leftArrowBtn;
    public ItemMainArrow rightArrowBtn;
    public GList levelList;
    public GImage proBgImg;
    public GImage proImg;
    public GList rewardList;
    public FGUITextField titleLb;
    public GButton explainBtn;
    public GGroup gContent;
    public ItemMainGoBtn goBtn;
    public ItemMainGoNewChapterBtn goChapterBtn;
    public GGroup gBottom;
    public GGraph topGra;
    public GGraph bottomGra;
    public GGraph bottom1Gra;
    public ItemMainGoBtn go1Btn;
    public ItemMainGoBtn go2Btn;
    public ItemMainGoBtn go3Btn;
    public LayerMain(string subName) : base(subName)
    {
    }

    public override void ConstructFromXML(FairyGUI.Utils.XML xml)
    {
        base.ConstructFromXML(xml);

        try
        {
            if (subName == KEYS.none)
            {
                diamondComp = (ItemResAdd)GetChildAt(1);
                goldComp = (ItemResAdd)GetChildAt(2);
                adComp = (ItemRes)GetChildAt(3);
                gResTop1 = (GGroup)GetChildAt(4);
                energyComp = (ItemResEnergyAdd)GetChildAt(5);
                starComp = (ItemRes)GetChildAt(6);
                gResTop2 = (GGroup)GetChildAt(7);
                gTop = (GGroup)GetChildAt(8);
                rankBtn = (GButton)GetChildAt(9);
                settingBtn = (GButton)GetChildAt(10);
                rightFuncBtnList = (GList)GetChildAt(13);
                leftFuncBtnList = (GList)GetChildAt(15);
                leftArrowBtn = (ItemMainArrow)GetChildAt(16);
                rightArrowBtn = (ItemMainArrow)GetChildAt(17);
                levelList = (GList)GetChildAt(18);
                proBgImg = (GImage)GetChildAt(19);
                proImg = (GImage)GetChildAt(20);
                rewardList = (GList)GetChildAt(21);
                titleLb = (FGUITextField)GetChildAt(22);
                explainBtn = (GButton)GetChildAt(23);
                gContent = (GGroup)GetChildAt(24);
                goBtn = (ItemMainGoBtn)GetChildAt(25);
                goChapterBtn = (ItemMainGoNewChapterBtn)GetChildAt(26);
                gBottom = (GGroup)GetChildAt(27);
                topGra = (GGraph)GetChildAt(28);
                bottomGra = (GGraph)GetChildAt(29);
                bottom1Gra = (GGraph)GetChildAt(30);
                go1Btn = (ItemMainGoBtn)GetChildAt(31);
                go2Btn = (ItemMainGoBtn)GetChildAt(32);
                go3Btn = (ItemMainGoBtn)GetChildAt(33);
            }
        }
        catch (Exception e)
        {
            Ctrl.errorLog("[解析FGUI错误] 尝试重新导出fgui到unity项目");
        }
    }
}

public partial class LayerMainData : IShowData
{
    // logic子节点
}

public partial class LayerMainLogic : BaseLogic
{

    /** 模块类型从定义 */
    public LayerMain model => (LayerMain) _model;
    /** 显示模块数据从定义 */
    public LayerMainData showData
    {
        get => (LayerMainData)_showData;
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

    public LayerMainLogic(string subModelName = "none", string name = "LayerMainLogic"):base(name,subModelName)
    {
        bindChilds();
    }

    private void bindChilds()
    {
    }

    /** 绑定模块名字函数 */
    public override string getModelName()
    {
        return "LayerMain";
    }

    /** 获取UUID */
    public override string getModelUUID()
    {
        return LayerMain.KEYS.uuidDict[this.subModelName];
    }

    /** 获取类型 */
    public override int getViewType()
    {
        return 2;
    }

    /** 资源所在包FGUI资源包名 */
    public override string getPackageName()
    {
        return "LayerMain";
    }

    /** 静态方法 - 构建默认数据 */
    public static LayerMainData newData()
    {
        LayerMainData showData = new LayerMainData();
        return showData;
    }

    /** 构建默认数据 */
    public override IShowData getData()
    {
        return newData();
    }

    /** 显示界面调用接口 */
    public static int show(string modelName, LayerMainData showData = null, Action<bool> showOver = null)
    {
        if (!LayerMain.KEYS.uuidDict.contains(modelName))
        {
            Ctrl.errorLog("[LayerMain] 不存在 子模块 " + modelName);
            return -1;
        }
        if(showData == null)
        {
            showData = newData();
        }
        int serialID = GameC.fgui.addView(new LayerMainLogic(modelName), showData, showOver);
        serialIDDict[serialID] = serialID;
        return serialID;
    }

    /** 显示界面调用接口 */
    public static int show(LayerMainData showData = null, Action<bool> showOver = null)
    {
        return show( LayerMain.KEYS.none ,showData, showOver);
    }

    /** 带有加载完成的回调 */
    public static int show(Action<bool> showOver)
    {
        return show( LayerMain.KEYS.none ,null, showOver);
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