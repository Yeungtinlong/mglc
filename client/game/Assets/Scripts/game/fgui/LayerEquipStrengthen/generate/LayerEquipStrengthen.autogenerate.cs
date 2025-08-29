/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using UnityEngine;
using ShineEngine;

public class LayerEquipStrengthen : BaseModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://5b2c5njhh9of0" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new LayerEquipStrengthen(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public LayerEquipStrengthenLogic logic => (LayerEquipStrengthenLogic) _logic;

    public Controller navController;
    public ItemEquipStrengthenTop topView;
    public ItemEquipStrengthenIndicator indic1;
    public ItemEquipStrengthenIndicator indic2;
    public ItemEquipStrengthenIndicator indic3;
    public ItemEquipStrengthenIndicator indic4;
    public ItemEquipStrengthenIndicator indic5;
    public ItemEquipStrengthenIndicator indic6;
    public FGUILoader heroLoader;
    public GGroup indicatorGroup;
    public GButton previousBtn;
    public GButton nextBtn;
    public FGUITextField curLevelLb;
    public FGUITextField nextLevelLb;
    public GGroup nextLevelGroup;
    public GImage progressBar;
    public FGUITextField expLb;
    public GList mainAttrList;
    public GList minorAttrList;
    public FGUITextField tipsLb;
    public GGroup attrGroup;
    public GList resList;
    public GButton addBtn;
    public GButton strengthenBtn;
    public GButton backBtn;
    public GList navList;
    public ItemEffectObj addEffectObj;
    public ItemEffectObj upgradeEffectObj;
    public ItemSpineAnim fingerAniComp;
    public LayerEquipStrengthen(string subName) : base(subName)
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
                topView = (ItemEquipStrengthenTop)GetChildAt(2);
                indic1 = (ItemEquipStrengthenIndicator)GetChildAt(3);
                indic2 = (ItemEquipStrengthenIndicator)GetChildAt(4);
                indic3 = (ItemEquipStrengthenIndicator)GetChildAt(5);
                indic4 = (ItemEquipStrengthenIndicator)GetChildAt(6);
                indic5 = (ItemEquipStrengthenIndicator)GetChildAt(7);
                indic6 = (ItemEquipStrengthenIndicator)GetChildAt(8);
                heroLoader = (FGUILoader)GetChildAt(10);
                indicatorGroup = (GGroup)GetChildAt(11);
                previousBtn = (GButton)GetChildAt(12);
                nextBtn = (GButton)GetChildAt(13);
                curLevelLb = (FGUITextField)GetChildAt(14);
                nextLevelLb = (FGUITextField)GetChildAt(16);
                nextLevelGroup = (GGroup)GetChildAt(17);
                progressBar = (GImage)GetChildAt(19);
                expLb = (FGUITextField)GetChildAt(20);
                mainAttrList = (GList)GetChildAt(23);
                minorAttrList = (GList)GetChildAt(24);
                tipsLb = (FGUITextField)GetChildAt(25);
                attrGroup = (GGroup)GetChildAt(26);
                resList = (GList)GetChildAt(30);
                addBtn = (GButton)GetChildAt(31);
                strengthenBtn = (GButton)GetChildAt(32);
                backBtn = (GButton)GetChildAt(33);
                navList = (GList)GetChildAt(34);
                addEffectObj = (ItemEffectObj)GetChildAt(35);
                upgradeEffectObj = (ItemEffectObj)GetChildAt(36);
                fingerAniComp = (ItemSpineAnim)GetChildAt(37);
            }
        }
        catch (Exception e)
        {
            Ctrl.errorLog("[解析FGUI错误] 尝试重新导出fgui到unity项目");
        }
    }
}

public partial class LayerEquipStrengthenData : IShowData
{
    // logic子节点
}

public partial class LayerEquipStrengthenLogic : BaseLogic
{

    /** 模块类型从定义 */
    public LayerEquipStrengthen model => (LayerEquipStrengthen) _model;
    /** 显示模块数据从定义 */
    public LayerEquipStrengthenData showData
    {
        get => (LayerEquipStrengthenData)_showData;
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

    public LayerEquipStrengthenLogic(string subModelName = "none", string name = "LayerEquipStrengthenLogic"):base(name,subModelName)
    {
        bindChilds();
    }

    private void bindChilds()
    {
    }

    /** 绑定模块名字函数 */
    public override string getModelName()
    {
        return "LayerEquipStrengthen";
    }

    /** 获取UUID */
    public override string getModelUUID()
    {
        return LayerEquipStrengthen.KEYS.uuidDict[this.subModelName];
    }

    /** 获取类型 */
    public override int getViewType()
    {
        return 2;
    }

    /** 资源所在包FGUI资源包名 */
    public override string getPackageName()
    {
        return "LayerEquipStrengthen";
    }

    /** 静态方法 - 构建默认数据 */
    public static LayerEquipStrengthenData newData()
    {
        LayerEquipStrengthenData showData = new LayerEquipStrengthenData();
        return showData;
    }

    /** 构建默认数据 */
    public override IShowData getData()
    {
        return newData();
    }

    /** 显示界面调用接口 */
    public static int show(string modelName, LayerEquipStrengthenData showData = null, Action<bool> showOver = null)
    {
        if (!LayerEquipStrengthen.KEYS.uuidDict.contains(modelName))
        {
            Ctrl.errorLog("[LayerEquipStrengthen] 不存在 子模块 " + modelName);
            return -1;
        }
        if(showData == null)
        {
            showData = newData();
        }
        int serialID = GameC.fgui.addView(new LayerEquipStrengthenLogic(modelName), showData, showOver);
        serialIDDict[serialID] = serialID;
        return serialID;
    }

    /** 显示界面调用接口 */
    public static int show(LayerEquipStrengthenData showData = null, Action<bool> showOver = null)
    {
        return show( LayerEquipStrengthen.KEYS.none ,showData, showOver);
    }

    /** 带有加载完成的回调 */
    public static int show(Action<bool> showOver)
    {
        return show( LayerEquipStrengthen.KEYS.none ,null, showOver);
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