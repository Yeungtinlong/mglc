/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using UnityEngine;
using ShineEngine;

public class SystemRealName : BaseModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://kb2qcfd1inw20" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new SystemRealName(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public SystemRealNameLogic logic => (SystemRealNameLogic) _logic;

    public GTextInput inputName;
    public GTextInput inputValue;
    public GButton agree;
    public GButton exitBtn;
    public GButton authBtn;
    public itemRealNameTIps tips;
    public SystemRealName(string subName) : base(subName)
    {
    }

    public override void ConstructFromXML(FairyGUI.Utils.XML xml)
    {
        base.ConstructFromXML(xml);

        try
        {
            if (subName == KEYS.none)
            {
                inputName = (GTextInput)GetChildAt(3);
                inputValue = (GTextInput)GetChildAt(5);
                agree = (GButton)GetChildAt(7);
                exitBtn = (GButton)GetChildAt(9);
                authBtn = (GButton)GetChildAt(10);
                tips = (itemRealNameTIps)GetChildAt(11);
            }
        }
        catch (Exception e)
        {
            Ctrl.errorLog("[解析FGUI错误] 尝试重新导出fgui到unity项目");
        }
    }
}

public partial class SystemRealNameData : IShowData
{
    // logic子节点
}

public partial class SystemRealNameLogic : BaseLogic
{

    /** 模块类型从定义 */
    public SystemRealName model => (SystemRealName) _model;
    /** 显示模块数据从定义 */
    public SystemRealNameData showData
    {
        get => (SystemRealNameData)_showData;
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

    public SystemRealNameLogic(string subModelName = "none", string name = "SystemRealNameLogic"):base(name,subModelName)
    {
        bindChilds();
    }

    private void bindChilds()
    {
    }

    /** 绑定模块名字函数 */
    public override string getModelName()
    {
        return "SystemRealName";
    }

    /** 获取UUID */
    public override string getModelUUID()
    {
        return SystemRealName.KEYS.uuidDict[this.subModelName];
    }

    /** 获取类型 */
    public override int getViewType()
    {
        return 8;
    }

    /** 资源所在包FGUI资源包名 */
    public override string getPackageName()
    {
        return "Shine";
    }

    /** 静态方法 - 构建默认数据 */
    public static SystemRealNameData newData()
    {
        SystemRealNameData showData = new SystemRealNameData();
        return showData;
    }

    /** 构建默认数据 */
    public override IShowData getData()
    {
        return newData();
    }

    /** 显示界面调用接口 */
    public static int show(string modelName, SystemRealNameData showData = null, Action<bool> showOver = null)
    {
        if (!SystemRealName.KEYS.uuidDict.contains(modelName))
        {
            Ctrl.errorLog("[SystemRealName] 不存在 子模块 " + modelName);
            return -1;
        }
        if(showData == null)
        {
            showData = newData();
        }
        int serialID = GameC.fgui.addView(new SystemRealNameLogic(modelName), showData, showOver);
        serialIDDict[serialID] = serialID;
        return serialID;
    }

    /** 显示界面调用接口 */
    public static int show(SystemRealNameData showData = null, Action<bool> showOver = null)
    {
        return show( SystemRealName.KEYS.none ,showData, showOver);
    }

    /** 带有加载完成的回调 */
    public static int show(Action<bool> showOver)
    {
        return show( SystemRealName.KEYS.none ,null, showOver);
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