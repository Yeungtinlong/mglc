/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using UnityEngine;
using ShineEngine;

public class LayerEquipDetail : BaseModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://5ex3g0pch9of0" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new LayerEquipDetail(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public LayerEquipDetailLogic logic => (LayerEquipDetailLogic) _logic;

    public Controller colorController;
    public Controller maskController;
    public GGraph clickImg;
    public ItemEquipDetail detailComp1;
    public ItemEquipDetail detailComp2;
    public FGUITextField curPowerValLb;
    public FGUITextField afterPowerValLb;
    public GGroup powerGroup;
    public GList equipList;
    public GButton backBtn;
    public LayerEquipDetail(string subName) : base(subName)
    {
    }

    public override void ConstructFromXML(FairyGUI.Utils.XML xml)
    {
        base.ConstructFromXML(xml);

        try
        {
            if (subName == KEYS.none)
            {
                colorController = GetControllerAt(0);
                maskController = GetControllerAt(1);
                clickImg = (GGraph)GetChildAt(3);
                detailComp1 = (ItemEquipDetail)GetChildAt(4);
                detailComp2 = (ItemEquipDetail)GetChildAt(5);
                curPowerValLb = (FGUITextField)GetChildAt(8);
                afterPowerValLb = (FGUITextField)GetChildAt(10);
                powerGroup = (GGroup)GetChildAt(11);
                equipList = (GList)GetChildAt(12);
                backBtn = (GButton)GetChildAt(14);
            }
        }
        catch (Exception e)
        {
            Ctrl.errorLog("[解析FGUI错误] 尝试重新导出fgui到unity项目");
        }
    }
}

public partial class LayerEquipDetailData : IShowData
{
    // logic子节点
}

public partial class LayerEquipDetailLogic : BaseLogic
{

    /** 模块类型从定义 */
    public LayerEquipDetail model => (LayerEquipDetail) _model;
    /** 显示模块数据从定义 */
    public LayerEquipDetailData showData
    {
        get => (LayerEquipDetailData)_showData;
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

    public LayerEquipDetailLogic(string subModelName = "none", string name = "LayerEquipDetailLogic"):base(name,subModelName)
    {
        bindChilds();
    }

    private void bindChilds()
    {
    }

    /** 绑定模块名字函数 */
    public override string getModelName()
    {
        return "LayerEquipDetail";
    }

    /** 获取UUID */
    public override string getModelUUID()
    {
        return LayerEquipDetail.KEYS.uuidDict[this.subModelName];
    }

    /** 获取类型 */
    public override int getViewType()
    {
        return 2;
    }

    /** 资源所在包FGUI资源包名 */
    public override string getPackageName()
    {
        return "LayerEquipDetail";
    }

    /** 静态方法 - 构建默认数据 */
    public static LayerEquipDetailData newData()
    {
        LayerEquipDetailData showData = new LayerEquipDetailData();
        return showData;
    }

    /** 构建默认数据 */
    public override IShowData getData()
    {
        return newData();
    }

    /** 显示界面调用接口 */
    public static int show(string modelName, LayerEquipDetailData showData = null, Action<bool> showOver = null)
    {
        if (!LayerEquipDetail.KEYS.uuidDict.contains(modelName))
        {
            Ctrl.errorLog("[LayerEquipDetail] 不存在 子模块 " + modelName);
            return -1;
        }
        if(showData == null)
        {
            showData = newData();
        }
        int serialID = GameC.fgui.addView(new LayerEquipDetailLogic(modelName), showData, showOver);
        serialIDDict[serialID] = serialID;
        return serialID;
    }

    /** 显示界面调用接口 */
    public static int show(LayerEquipDetailData showData = null, Action<bool> showOver = null)
    {
        return show( LayerEquipDetail.KEYS.none ,showData, showOver);
    }

    /** 带有加载完成的回调 */
    public static int show(Action<bool> showOver)
    {
        return show( LayerEquipDetail.KEYS.none ,null, showOver);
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