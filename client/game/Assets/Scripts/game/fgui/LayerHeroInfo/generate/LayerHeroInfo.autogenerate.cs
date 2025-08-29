/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using UnityEngine;
using ShineEngine;

public class LayerHeroInfo : BaseModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://7qs1qymqupf12" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new LayerHeroInfo(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public LayerHeroInfoLogic logic => (LayerHeroInfoLogic) _logic;

    public Controller navController;
    public Controller campController;
    public GLabel titleComp;
    public FGUILoader campLoader;
    public FGUILoader qualityLoader;
    public GList tagList;
    public GList pageList;
    public GButton backBtn;
    public GList navList;
    public GButton nextBtn;
    public GButton lastBtn;
    public LayerHeroInfo(string subName) : base(subName)
    {
    }

    public override void ConstructFromXML(FairyGUI.Utils.XML xml)
    {
        base.ConstructFromXML(xml);

        try
        {
            if (subName == KEYS.none)
            {
                navController = GetControllerAt(0);
                campController = GetControllerAt(1);
                titleComp = (GLabel)GetChildAt(2);
                campLoader = (FGUILoader)GetChildAt(3);
                qualityLoader = (FGUILoader)GetChildAt(4);
                tagList = (GList)GetChildAt(5);
                pageList = (GList)GetChildAt(6);
                backBtn = (GButton)GetChildAt(7);
                navList = (GList)GetChildAt(8);
                nextBtn = (GButton)GetChildAt(9);
                lastBtn = (GButton)GetChildAt(10);
            }
        }
        catch (Exception e)
        {
            Ctrl.errorLog("[解析FGUI错误] 尝试重新导出fgui到unity项目");
        }
    }
}

public partial class LayerHeroInfoData : IShowData
{
    // logic子节点
}

public partial class LayerHeroInfoLogic : BaseLogic
{

    /** 模块类型从定义 */
    public LayerHeroInfo model => (LayerHeroInfo) _model;
    /** 显示模块数据从定义 */
    public LayerHeroInfoData showData
    {
        get => (LayerHeroInfoData)_showData;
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

    public LayerHeroInfoLogic(string subModelName = "none", string name = "LayerHeroInfoLogic"):base(name,subModelName)
    {
        bindChilds();
    }

    private void bindChilds()
    {
    }

    /** 绑定模块名字函数 */
    public override string getModelName()
    {
        return "LayerHeroInfo";
    }

    /** 获取UUID */
    public override string getModelUUID()
    {
        return LayerHeroInfo.KEYS.uuidDict[this.subModelName];
    }

    /** 获取类型 */
    public override int getViewType()
    {
        return 2;
    }

    /** 资源所在包FGUI资源包名 */
    public override string getPackageName()
    {
        return "LayerHeroInfo";
    }

    /** 静态方法 - 构建默认数据 */
    public static LayerHeroInfoData newData()
    {
        LayerHeroInfoData showData = new LayerHeroInfoData();
        return showData;
    }

    /** 构建默认数据 */
    public override IShowData getData()
    {
        return newData();
    }

    /** 显示界面调用接口 */
    public static int show(string modelName, LayerHeroInfoData showData = null, Action<bool> showOver = null)
    {
        if (!LayerHeroInfo.KEYS.uuidDict.contains(modelName))
        {
            Ctrl.errorLog("[LayerHeroInfo] 不存在 子模块 " + modelName);
            return -1;
        }
        if(showData == null)
        {
            showData = newData();
        }
        int serialID = GameC.fgui.addView(new LayerHeroInfoLogic(modelName), showData, showOver);
        serialIDDict[serialID] = serialID;
        return serialID;
    }

    /** 显示界面调用接口 */
    public static int show(LayerHeroInfoData showData = null, Action<bool> showOver = null)
    {
        return show( LayerHeroInfo.KEYS.none ,showData, showOver);
    }

    /** 带有加载完成的回调 */
    public static int show(Action<bool> showOver)
    {
        return show( LayerHeroInfo.KEYS.none ,null, showOver);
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