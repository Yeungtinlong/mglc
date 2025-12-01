/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using UnityEngine;
using ShineEngine;

public class UIBattleNew : BaseModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://6xofei9ftyyi2d" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new UIBattleNew(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public UIBattleNewLogic logic => (UIBattleNewLogic) _logic;

    public GGraph maskGra;
    public ItemBattleRed redComp;
    public ItemBattleStat statComp;
    public ItemBattleWarn warnComp;
    public GGraph warnPosGra;
    public ItemSelectCardContent cardComp;
    public ItemBattleInfo infoComp;
    public ItemBattleSelectPedestal selectPedestalComp;
    public ItemBattleLoading loadingComp;
    public UIBattleNew(string subName) : base(subName)
    {
    }

    public override void ConstructFromXML(FairyGUI.Utils.XML xml)
    {
        base.ConstructFromXML(xml);

        try
        {
            if (subName == KEYS.none)
            {
                maskGra = (GGraph)GetChildAt(0);
                redComp = (ItemBattleRed)GetChildAt(1);
                statComp = (ItemBattleStat)GetChildAt(2);
                warnComp = (ItemBattleWarn)GetChildAt(3);
                warnPosGra = (GGraph)GetChildAt(4);
                cardComp = (ItemSelectCardContent)GetChildAt(5);
                infoComp = (ItemBattleInfo)GetChildAt(6);
                selectPedestalComp = (ItemBattleSelectPedestal)GetChildAt(7);
                loadingComp = (ItemBattleLoading)GetChildAt(8);
            }
        }
        catch (Exception e)
        {
            Ctrl.errorLog("[解析FGUI错误] 尝试重新导出fgui到unity项目");
        }
    }
}

public partial class UIBattleNewData : IShowData
{
    // logic子节点
}

public partial class UIBattleNewLogic : BaseLogic
{

    /** 模块类型从定义 */
    public UIBattleNew model => (UIBattleNew) _model;
    /** 显示模块数据从定义 */
    public UIBattleNewData showData
    {
        get => (UIBattleNewData)_showData;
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

    public UIBattleNewLogic(string subModelName = "none", string name = "UIBattleNewLogic"):base(name,subModelName)
    {
        bindChilds();
    }

    private void bindChilds()
    {
    }

    /** 绑定模块名字函数 */
    public override string getModelName()
    {
        return "UIBattleNew";
    }

    /** 获取UUID */
    public override string getModelUUID()
    {
        return UIBattleNew.KEYS.uuidDict[this.subModelName];
    }

    /** 获取类型 */
    public override int getViewType()
    {
        return 3;
    }

    /** 资源所在包FGUI资源包名 */
    public override string getPackageName()
    {
        return "UIBattle";
    }

    /** 静态方法 - 构建默认数据 */
    public static UIBattleNewData newData()
    {
        UIBattleNewData showData = new UIBattleNewData();
        return showData;
    }

    /** 构建默认数据 */
    public override IShowData getData()
    {
        return newData();
    }

    /** 显示界面调用接口 */
    public static int show(string modelName, UIBattleNewData showData = null, Action<bool> showOver = null)
    {
        if (!UIBattleNew.KEYS.uuidDict.contains(modelName))
        {
            Ctrl.errorLog("[UIBattleNew] 不存在 子模块 " + modelName);
            return -1;
        }
        if(showData == null)
        {
            showData = newData();
        }
        int serialID = GameC.fgui.addView(new UIBattleNewLogic(modelName), showData, showOver);
        serialIDDict[serialID] = serialID;
        return serialID;
    }

    /** 显示界面调用接口 */
    public static int show(UIBattleNewData showData = null, Action<bool> showOver = null)
    {
        return show( UIBattleNew.KEYS.none ,showData, showOver);
    }

    /** 带有加载完成的回调 */
    public static int show(Action<bool> showOver)
    {
        return show( UIBattleNew.KEYS.none ,null, showOver);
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