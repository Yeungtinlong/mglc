/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using UnityEngine;
using ShineEngine;

public class LayerTurret : BaseModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://17jkdhz6rdox0" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new LayerTurret(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public LayerTurretLogic logic => (LayerTurretLogic) _logic;

    public ItemResNewAdd goldComp;
    public GGroup gTop;
    public GList turretList;
    public FGUITextField levelLb;
    public GGroup gContent;
    public ImteTurretLevelBtn levelBtn;
    public GGroup gBottom;
    public GGraph topGra;
    public GGraph bottomGra;
    public GGraph bottom1Gra;
    public LayerTurret(string subName) : base(subName)
    {
    }

    public override void ConstructFromXML(FairyGUI.Utils.XML xml)
    {
        base.ConstructFromXML(xml);

        try
        {
            if (subName == KEYS.none)
            {
                goldComp = (ItemResNewAdd)GetChildAt(1);
                gTop = (GGroup)GetChildAt(2);
                turretList = (GList)GetChildAt(4);
                levelLb = (FGUITextField)GetChildAt(5);
                gContent = (GGroup)GetChildAt(6);
                levelBtn = (ImteTurretLevelBtn)GetChildAt(7);
                gBottom = (GGroup)GetChildAt(8);
                topGra = (GGraph)GetChildAt(9);
                bottomGra = (GGraph)GetChildAt(10);
                bottom1Gra = (GGraph)GetChildAt(11);
            }
        }
        catch (Exception e)
        {
            Ctrl.errorLog("[解析FGUI错误] 尝试重新导出fgui到unity项目");
        }
    }
}

public partial class LayerTurretData : IShowData
{
    // logic子节点
}

public partial class LayerTurretLogic : BaseLogic
{

    /** 模块类型从定义 */
    public LayerTurret model => (LayerTurret) _model;
    /** 显示模块数据从定义 */
    public LayerTurretData showData
    {
        get => (LayerTurretData)_showData;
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

    public LayerTurretLogic(string subModelName = "none", string name = "LayerTurretLogic"):base(name,subModelName)
    {
        bindChilds();
    }

    private void bindChilds()
    {
    }

    /** 绑定模块名字函数 */
    public override string getModelName()
    {
        return "LayerTurret";
    }

    /** 获取UUID */
    public override string getModelUUID()
    {
        return LayerTurret.KEYS.uuidDict[this.subModelName];
    }

    /** 获取类型 */
    public override int getViewType()
    {
        return 2;
    }

    /** 资源所在包FGUI资源包名 */
    public override string getPackageName()
    {
        return "LayerTurret";
    }

    /** 静态方法 - 构建默认数据 */
    public static LayerTurretData newData()
    {
        LayerTurretData showData = new LayerTurretData();
        return showData;
    }

    /** 构建默认数据 */
    public override IShowData getData()
    {
        return newData();
    }

    /** 显示界面调用接口 */
    public static int show(string modelName, LayerTurretData showData = null, Action<bool> showOver = null)
    {
        if (!LayerTurret.KEYS.uuidDict.contains(modelName))
        {
            Ctrl.errorLog("[LayerTurret] 不存在 子模块 " + modelName);
            return -1;
        }
        if(showData == null)
        {
            showData = newData();
        }
        int serialID = GameC.fgui.addView(new LayerTurretLogic(modelName), showData, showOver);
        serialIDDict[serialID] = serialID;
        return serialID;
    }

    /** 显示界面调用接口 */
    public static int show(LayerTurretData showData = null, Action<bool> showOver = null)
    {
        return show( LayerTurret.KEYS.none ,showData, showOver);
    }

    /** 带有加载完成的回调 */
    public static int show(Action<bool> showOver)
    {
        return show( LayerTurret.KEYS.none ,null, showOver);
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