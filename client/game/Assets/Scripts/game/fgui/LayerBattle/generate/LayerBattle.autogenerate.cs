/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using UnityEngine;
using ShineEngine;

public class LayerBattle : BaseModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://7du4ub9hffsu0" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new LayerBattle(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public LayerBattleLogic logic => (LayerBattleLogic) _logic;

    public FGUILoader bg;
    public FGUITextField titleLb;
    public ItemBattleSpineEffectGroup bottomEffectGroup;
    public ItemBattleRoleGroup roleGroup;
    public ItemFloatingTextGroup floatingTextGroup;
    public ItemBattleSpineEffectGroup topEffectGroup;
    public FGUITextField roundTipLb;
    public FGUITextField battleTimeLb;
    public GButton cardBuffBtn;
    public FGUITextField skillDescLb;
    public GList skillList;
    public ItemBattleRoleSkill cardSkill;
    public ItemBattleCard cardComp;
    public ItemBattleNavBtn speedBtn;
    public ItemBattleNavBtn autoBtn;
    public GButton pauseBtn;
    public GList showSkillList;
    public LayerBattle(string subName) : base(subName)
    {
    }

    public override void ConstructFromXML(FairyGUI.Utils.XML xml)
    {
        base.ConstructFromXML(xml);

        try
        {
            if (subName == KEYS.none)
            {
                bg = (FGUILoader)GetChildAt(0);
                titleLb = (FGUITextField)GetChildAt(2);
                bottomEffectGroup = (ItemBattleSpineEffectGroup)GetChildAt(3);
                roleGroup = (ItemBattleRoleGroup)GetChildAt(4);
                floatingTextGroup = (ItemFloatingTextGroup)GetChildAt(5);
                topEffectGroup = (ItemBattleSpineEffectGroup)GetChildAt(6);
                roundTipLb = (FGUITextField)GetChildAt(7);
                battleTimeLb = (FGUITextField)GetChildAt(8);
                cardBuffBtn = (GButton)GetChildAt(9);
                skillDescLb = (FGUITextField)GetChildAt(10);
                skillList = (GList)GetChildAt(11);
                cardSkill = (ItemBattleRoleSkill)GetChildAt(12);
                cardComp = (ItemBattleCard)GetChildAt(13);
                speedBtn = (ItemBattleNavBtn)GetChildAt(14);
                autoBtn = (ItemBattleNavBtn)GetChildAt(15);
                pauseBtn = (GButton)GetChildAt(16);
                showSkillList = (GList)GetChildAt(17);
            }
        }
        catch (Exception e)
        {
            Ctrl.errorLog("[解析FGUI错误] 尝试重新导出fgui到unity项目");
        }
    }
}

public partial class LayerBattleData : IShowData
{
    // logic子节点
}

public partial class LayerBattleLogic : BaseLogic
{

    /** 模块类型从定义 */
    public LayerBattle model => (LayerBattle) _model;
    /** 显示模块数据从定义 */
    public LayerBattleData showData
    {
        get => (LayerBattleData)_showData;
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

    public LayerBattleLogic(string subModelName = "none", string name = "LayerBattleLogic"):base(name,subModelName)
    {
        bindChilds();
    }

    private void bindChilds()
    {
    }

    /** 绑定模块名字函数 */
    public override string getModelName()
    {
        return "LayerBattle";
    }

    /** 获取UUID */
    public override string getModelUUID()
    {
        return LayerBattle.KEYS.uuidDict[this.subModelName];
    }

    /** 获取类型 */
    public override int getViewType()
    {
        return 2;
    }

    /** 资源所在包FGUI资源包名 */
    public override string getPackageName()
    {
        return "LayerBattle";
    }

    /** 静态方法 - 构建默认数据 */
    public static LayerBattleData newData()
    {
        LayerBattleData showData = new LayerBattleData();
        return showData;
    }

    /** 构建默认数据 */
    public override IShowData getData()
    {
        return newData();
    }

    /** 显示界面调用接口 */
    public static int show(string modelName, LayerBattleData showData = null, Action<bool> showOver = null)
    {
        if (!LayerBattle.KEYS.uuidDict.contains(modelName))
        {
            Ctrl.errorLog("[LayerBattle] 不存在 子模块 " + modelName);
            return -1;
        }
        if(showData == null)
        {
            showData = newData();
        }
        int serialID = GameC.fgui.addView(new LayerBattleLogic(modelName), showData, showOver);
        serialIDDict[serialID] = serialID;
        return serialID;
    }

    /** 显示界面调用接口 */
    public static int show(LayerBattleData showData = null, Action<bool> showOver = null)
    {
        return show( LayerBattle.KEYS.none ,showData, showOver);
    }

    /** 带有加载完成的回调 */
    public static int show(Action<bool> showOver)
    {
        return show( LayerBattle.KEYS.none ,null, showOver);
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