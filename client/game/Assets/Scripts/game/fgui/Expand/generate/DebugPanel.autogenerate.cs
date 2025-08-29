/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using UnityEngine;
using ShineEngine;

public class DebugPanel : BaseModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://7xc6i7dllhtb0" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new DebugPanel(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public DebugPanelLogic logic => (DebugPanelLogic) _logic;

    public Controller show;
    public GList list;
    public FGUITextField tipsLb;
    public GTextInput inputLb;
    public GButton execBtn;
    public FGUITextField graphicsOnStage;
    public FGUITextField objectsOnStage;
    public FGUITextField useTime;
    public FGUITextField pos;
    public itemDebugCtrlGroup ctrlGroup;
    public GGraph point;
    public FGUITextField targetName;
    public GGraph touchMask;
    public DebugPanel(string subName) : base(subName)
    {
    }

    public override void ConstructFromXML(FairyGUI.Utils.XML xml)
    {
        base.ConstructFromXML(xml);

        try
        {
            if (subName == KEYS.none)
            {
                show = GetControllerAt(0);
                list = (GList)GetChildAt(1);
                tipsLb = (FGUITextField)GetChildAt(4);
                inputLb = (GTextInput)GetChildAt(6);
                execBtn = (GButton)GetChildAt(7);
                graphicsOnStage = (FGUITextField)GetChildAt(8);
                objectsOnStage = (FGUITextField)GetChildAt(9);
                useTime = (FGUITextField)GetChildAt(10);
                pos = (FGUITextField)GetChildAt(11);
                ctrlGroup = (itemDebugCtrlGroup)GetChildAt(13);
                point = (GGraph)GetChildAt(14);
                targetName = (FGUITextField)GetChildAt(15);
                touchMask = (GGraph)GetChildAt(16);
            }
        }
        catch (Exception e)
        {
            Ctrl.errorLog("[解析FGUI错误] 尝试重新导出fgui到unity项目");
        }
    }
}

public partial class DebugPanelData : IShowData
{
    // logic子节点
}

public partial class DebugPanelLogic : BaseLogic
{

    /** 模块类型从定义 */
    public DebugPanel model => (DebugPanel) _model;
    /** 显示模块数据从定义 */
    public DebugPanelData showData
    {
        get => (DebugPanelData)_showData;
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

    public DebugPanelLogic(string subModelName = "none", string name = "DebugPanelLogic"):base(name,subModelName)
    {
        bindChilds();
    }

    private void bindChilds()
    {
    }

    /** 绑定模块名字函数 */
    public override string getModelName()
    {
        return "DebugPanel";
    }

    /** 获取UUID */
    public override string getModelUUID()
    {
        return DebugPanel.KEYS.uuidDict[this.subModelName];
    }

    /** 获取类型 */
    public override int getViewType()
    {
        return 9;
    }

    /** 资源所在包FGUI资源包名 */
    public override string getPackageName()
    {
        return "Expand";
    }

    /** 静态方法 - 构建默认数据 */
    public static DebugPanelData newData()
    {
        DebugPanelData showData = new DebugPanelData();
        return showData;
    }

    /** 构建默认数据 */
    public override IShowData getData()
    {
        return newData();
    }

    /** 显示界面调用接口 */
    public static int show(string modelName, DebugPanelData showData = null, Action<bool> showOver = null)
    {
        if (!DebugPanel.KEYS.uuidDict.contains(modelName))
        {
            Ctrl.errorLog("[DebugPanel] 不存在 子模块 " + modelName);
            return -1;
        }
        if(showData == null)
        {
            showData = newData();
        }
        int serialID = GameC.fgui.addView(new DebugPanelLogic(modelName), showData, showOver);
        serialIDDict[serialID] = serialID;
        return serialID;
    }

    /** 显示界面调用接口 */
    public static int show(DebugPanelData showData = null, Action<bool> showOver = null)
    {
        return show( DebugPanel.KEYS.none ,showData, showOver);
    }

    /** 带有加载完成的回调 */
    public static int show(Action<bool> showOver)
    {
        return show( DebugPanel.KEYS.none ,null, showOver);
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