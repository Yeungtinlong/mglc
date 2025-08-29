/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using UnityEngine;
using ShineEngine;

public class LayerHero : BaseModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://9647a42kbmqu0" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new LayerHero(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public LayerHeroLogic logic => (LayerHeroLogic) _logic;

    public GGraph bgEffect;
    public GGraph wordEffect;
    public TopInfo topInfo;
    public FGUILoader iconLoader;
    public ItemResBtn runeBtn;
    public FGUITextField numLb;
    public ItemSpineAnim radishAnim;
    public ItemFuncBtn heroBtn;
    public ItemFuncBtn equipBtn;
    public ItemFuncBtn bagBtn;
    public ItemBattleEntry battleAnim;
    public ItemHeroInfo heroInfo;
    public GGraph mask;
    public ItemSpineAnim guideAnim;
    public ItemSpineAnim idleAnim;
    public GGraph clickRange;
    public ItemSpineAnim fingerAniComp;
    public LayerHero(string subName) : base(subName)
    {
    }

    public override void ConstructFromXML(FairyGUI.Utils.XML xml)
    {
        base.ConstructFromXML(xml);

        try
        {
            if (subName == KEYS.none)
            {
                bgEffect = (GGraph)GetChildAt(0);
                wordEffect = (GGraph)GetChildAt(1);
                topInfo = (TopInfo)GetChildAt(2);
                iconLoader = (FGUILoader)GetChildAt(3);
                runeBtn = (ItemResBtn)GetChildAt(5);
                numLb = (FGUITextField)GetChildAt(6);
                radishAnim = (ItemSpineAnim)GetChildAt(7);
                heroBtn = (ItemFuncBtn)GetChildAt(8);
                equipBtn = (ItemFuncBtn)GetChildAt(9);
                bagBtn = (ItemFuncBtn)GetChildAt(10);
                battleAnim = (ItemBattleEntry)GetChildAt(11);
                heroInfo = (ItemHeroInfo)GetChildAt(12);
                mask = (GGraph)GetChildAt(13);
                guideAnim = (ItemSpineAnim)GetChildAt(14);
                idleAnim = (ItemSpineAnim)GetChildAt(15);
                clickRange = (GGraph)GetChildAt(16);
                fingerAniComp = (ItemSpineAnim)GetChildAt(17);
            }
        }
        catch (Exception e)
        {
            Ctrl.errorLog("[解析FGUI错误] 尝试重新导出fgui到unity项目");
        }
    }
}

public partial class LayerHeroData : IShowData
{
    // logic子节点
    public TopInfoData topInfoData;
}

public partial class LayerHeroLogic : BaseLogic
{

    /** 模块类型从定义 */
    public LayerHero model => (LayerHero) _model;
    /** 显示模块数据从定义 */
    public LayerHeroData showData
    {
        get => (LayerHeroData)_showData;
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
    private TopInfoLogic topInfoLogic;

    /** 记录当前类型显示的所有弹窗serialid */
    private static IntIntMap serialIDDict = new IntIntMap();

    /** 获取弹窗数量 */
    public static int getViewCount()
    {
        return serialIDDict.length();
    }

    public LayerHeroLogic(string subModelName = "none", string name = "LayerHeroLogic"):base(name,subModelName)
    {
        bindChilds();
    }

    private void bindChilds()
    {
        bindChild(topInfoLogic = new TopInfoLogic("none","topInfo"));
    }

    /** 绑定模块名字函数 */
    public override string getModelName()
    {
        return "LayerHero";
    }

    /** 获取UUID */
    public override string getModelUUID()
    {
        return LayerHero.KEYS.uuidDict[this.subModelName];
    }

    /** 获取类型 */
    public override int getViewType()
    {
        return 2;
    }

    /** 资源所在包FGUI资源包名 */
    public override string getPackageName()
    {
        return "LayerHero";
    }

    /** 静态方法 - 构建默认数据 */
    public static LayerHeroData newData()
    {
        LayerHeroData showData = new LayerHeroData();
        showData.topInfoData = new TopInfoData();
        showData.__childDataDict["topInfo"] = showData.topInfoData;
        return showData;
    }

    /** 构建默认数据 */
    public override IShowData getData()
    {
        return newData();
    }

    /** 显示界面调用接口 */
    public static int show(string modelName, LayerHeroData showData = null, Action<bool> showOver = null)
    {
        if (!LayerHero.KEYS.uuidDict.contains(modelName))
        {
            Ctrl.errorLog("[LayerHero] 不存在 子模块 " + modelName);
            return -1;
        }
        if(showData == null)
        {
            showData = newData();
        }
        int serialID = GameC.fgui.addView(new LayerHeroLogic(modelName), showData, showOver);
        serialIDDict[serialID] = serialID;
        return serialID;
    }

    /** 显示界面调用接口 */
    public static int show(LayerHeroData showData = null, Action<bool> showOver = null)
    {
        return show( LayerHero.KEYS.none ,showData, showOver);
    }

    /** 带有加载完成的回调 */
    public static int show(Action<bool> showOver)
    {
        return show( LayerHero.KEYS.none ,null, showOver);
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