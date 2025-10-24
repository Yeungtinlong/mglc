/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using UnityEngine;
using ShineEngine;

public class LayerShop : BaseModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://112n83yxrdox0" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new LayerShop(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public LayerShopLogic logic => (LayerShopLogic) _logic;

    public ItemResNewAdd diamondComp;
    public ItemResNewAdd goldComp;
    public ItemResNew adComp;
    public GGroup gTop;
    public FGUITextField dayRewardTitleLb;
    public FGUITextField timeLb;
    public GList dayRewardShopList;
    public ItemShopDayRewardBtn dayRewardBtn;
    public GList shopList;
    public GGroup gContent;
    public GGraph topGra;
    public GGraph bottomGra;
    public GGraph bottom1Gra;
    public Transition contentAni;
    public LayerShop(string subName) : base(subName)
    {
    }

    public override void ConstructFromXML(FairyGUI.Utils.XML xml)
    {
        base.ConstructFromXML(xml);

        try
        {
            if (subName == KEYS.none)
            {
                diamondComp = (ItemResNewAdd)GetChildAt(3);
                goldComp = (ItemResNewAdd)GetChildAt(4);
                adComp = (ItemResNew)GetChildAt(5);
                gTop = (GGroup)GetChildAt(6);
                dayRewardTitleLb = (FGUITextField)GetChildAt(9);
                timeLb = (FGUITextField)GetChildAt(10);
                dayRewardShopList = (GList)GetChildAt(11);
                dayRewardBtn = (ItemShopDayRewardBtn)GetChildAt(12);
                shopList = (GList)GetChildAt(13);
                gContent = (GGroup)GetChildAt(14);
                topGra = (GGraph)GetChildAt(15);
                bottomGra = (GGraph)GetChildAt(16);
                bottom1Gra = (GGraph)GetChildAt(17);
                contentAni = GetTransitionAt(0);
            }
        }
        catch (Exception e)
        {
            Ctrl.errorLog("[解析FGUI错误] 尝试重新导出fgui到unity项目");
        }
    }
}

public partial class LayerShopData : IShowData
{
    // logic子节点
}

public partial class LayerShopLogic : BaseLogic
{

    /** 模块类型从定义 */
    public LayerShop model => (LayerShop) _model;
    /** 显示模块数据从定义 */
    public LayerShopData showData
    {
        get => (LayerShopData)_showData;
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

    public LayerShopLogic(string subModelName = "none", string name = "LayerShopLogic"):base(name,subModelName)
    {
        bindChilds();
    }

    private void bindChilds()
    {
    }

    /** 绑定模块名字函数 */
    public override string getModelName()
    {
        return "LayerShop";
    }

    /** 获取UUID */
    public override string getModelUUID()
    {
        return LayerShop.KEYS.uuidDict[this.subModelName];
    }

    /** 获取类型 */
    public override int getViewType()
    {
        return 2;
    }

    /** 资源所在包FGUI资源包名 */
    public override string getPackageName()
    {
        return "LayerShop";
    }

    /** 静态方法 - 构建默认数据 */
    public static LayerShopData newData()
    {
        LayerShopData showData = new LayerShopData();
        return showData;
    }

    /** 构建默认数据 */
    public override IShowData getData()
    {
        return newData();
    }

    /** 显示界面调用接口 */
    public static int show(string modelName, LayerShopData showData = null, Action<bool> showOver = null)
    {
        if (!LayerShop.KEYS.uuidDict.contains(modelName))
        {
            Ctrl.errorLog("[LayerShop] 不存在 子模块 " + modelName);
            return -1;
        }
        if(showData == null)
        {
            showData = newData();
        }
        int serialID = GameC.fgui.addView(new LayerShopLogic(modelName), showData, showOver);
        serialIDDict[serialID] = serialID;
        return serialID;
    }

    /** 显示界面调用接口 */
    public static int show(LayerShopData showData = null, Action<bool> showOver = null)
    {
        return show( LayerShop.KEYS.none ,showData, showOver);
    }

    /** 带有加载完成的回调 */
    public static int show(Action<bool> showOver)
    {
        return show( LayerShop.KEYS.none ,null, showOver);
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