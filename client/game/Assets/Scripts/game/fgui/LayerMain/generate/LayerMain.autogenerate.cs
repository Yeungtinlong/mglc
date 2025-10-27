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

    public ItemResNewAdd diamondComp;
    public ItemResNewAdd goldComp;
    public ItemResNew adComp;
    public GGroup gResTop1;
    public ItemResEnergyAdd energyComp;
    public ItemResNew starComp;
    public GGroup gResTop2;
    public GGroup gTop;
    public ItemMainContent contentComp;
    public ItemMainGoBtn goBtn;
    public ItemMainGoNewChapterBtn goChapterBtn;
    public GGroup gBottom;
    public GGraph topGra;
    public GGraph bottomGra;
    public GGraph bottom1Gra;
    public ItemMainGoBtn go1Btn;
    public ItemMainGoBtn go2Btn;
    public ItemMainGoBtn go3Btn;
    public Transition entryAni;
    public Transition topAni;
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
                diamondComp = (ItemResNewAdd)GetChildAt(1);
                goldComp = (ItemResNewAdd)GetChildAt(2);
                adComp = (ItemResNew)GetChildAt(3);
                gResTop1 = (GGroup)GetChildAt(4);
                energyComp = (ItemResEnergyAdd)GetChildAt(5);
                starComp = (ItemResNew)GetChildAt(6);
                gResTop2 = (GGroup)GetChildAt(7);
                gTop = (GGroup)GetChildAt(8);
                contentComp = (ItemMainContent)GetChildAt(9);
                goBtn = (ItemMainGoBtn)GetChildAt(10);
                goChapterBtn = (ItemMainGoNewChapterBtn)GetChildAt(11);
                gBottom = (GGroup)GetChildAt(12);
                topGra = (GGraph)GetChildAt(13);
                bottomGra = (GGraph)GetChildAt(14);
                bottom1Gra = (GGraph)GetChildAt(15);
                go1Btn = (ItemMainGoBtn)GetChildAt(16);
                go2Btn = (ItemMainGoBtn)GetChildAt(17);
                go3Btn = (ItemMainGoBtn)GetChildAt(18);
                entryAni = GetTransitionAt(0);
                topAni = GetTransitionAt(1);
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