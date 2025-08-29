/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using UnityEngine;
using ShineEngine;

public class LayerBattleArray : BaseModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://faymebabqegm0" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new LayerBattleArray(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public LayerBattleArrayLogic logic => (LayerBattleArrayLogic) _logic;

    public FGUITextField ownBattleValLb;
    public FGUITextField enemyBattleValLb;
    public FGUITextField placeLb;
    public GList heroList;
    public GButton backBtn;
    public GButton battleBtn;
    public ItemBattleArrayRemoveBtn removeBtn;
    public ItemSpineAnim heroAni1;
    public ItemSpineAnim heroAni3;
    public ItemSpineAnim heroAni4;
    public ItemSpineAnim heroAni2;
    public ItemSpineAnim heroAni5;
    public ItemSpineAnim heroAni6;
    public ItemSpineAnim heroAni8;
    public ItemSpineAnim heroAni9;
    public ItemSpineAnim heroAni7;
    public ItemSpineAnim heroAni10;
    public GButton nextBtn;
    public GButton preBtn;
    public FGUITextField waveLb;
    public LayerBattleArray(string subName) : base(subName)
    {
    }

    public override void ConstructFromXML(FairyGUI.Utils.XML xml)
    {
        base.ConstructFromXML(xml);

        try
        {
            if (subName == KEYS.none)
            {
                ownBattleValLb = (FGUITextField)GetChildAt(5);
                enemyBattleValLb = (FGUITextField)GetChildAt(6);
                placeLb = (FGUITextField)GetChildAt(8);
                heroList = (GList)GetChildAt(9);
                backBtn = (GButton)GetChildAt(10);
                battleBtn = (GButton)GetChildAt(11);
                removeBtn = (ItemBattleArrayRemoveBtn)GetChildAt(12);
                heroAni1 = (ItemSpineAnim)GetChildAt(23);
                heroAni3 = (ItemSpineAnim)GetChildAt(24);
                heroAni4 = (ItemSpineAnim)GetChildAt(25);
                heroAni2 = (ItemSpineAnim)GetChildAt(26);
                heroAni5 = (ItemSpineAnim)GetChildAt(27);
                heroAni6 = (ItemSpineAnim)GetChildAt(28);
                heroAni8 = (ItemSpineAnim)GetChildAt(29);
                heroAni9 = (ItemSpineAnim)GetChildAt(30);
                heroAni7 = (ItemSpineAnim)GetChildAt(31);
                heroAni10 = (ItemSpineAnim)GetChildAt(32);
                nextBtn = (GButton)GetChildAt(34);
                preBtn = (GButton)GetChildAt(35);
                waveLb = (FGUITextField)GetChildAt(36);
            }
        }
        catch (Exception e)
        {
            Ctrl.errorLog("[解析FGUI错误] 尝试重新导出fgui到unity项目");
        }
    }
}

public partial class LayerBattleArrayData : IShowData
{
    // logic子节点
}

public partial class LayerBattleArrayLogic : BaseLogic
{

    /** 模块类型从定义 */
    public LayerBattleArray model => (LayerBattleArray) _model;
    /** 显示模块数据从定义 */
    public LayerBattleArrayData showData
    {
        get => (LayerBattleArrayData)_showData;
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

    public LayerBattleArrayLogic(string subModelName = "none", string name = "LayerBattleArrayLogic"):base(name,subModelName)
    {
        bindChilds();
    }

    private void bindChilds()
    {
    }

    /** 绑定模块名字函数 */
    public override string getModelName()
    {
        return "LayerBattleArray";
    }

    /** 获取UUID */
    public override string getModelUUID()
    {
        return LayerBattleArray.KEYS.uuidDict[this.subModelName];
    }

    /** 获取类型 */
    public override int getViewType()
    {
        return 2;
    }

    /** 资源所在包FGUI资源包名 */
    public override string getPackageName()
    {
        return "LayerBattleArray";
    }

    /** 静态方法 - 构建默认数据 */
    public static LayerBattleArrayData newData()
    {
        LayerBattleArrayData showData = new LayerBattleArrayData();
        return showData;
    }

    /** 构建默认数据 */
    public override IShowData getData()
    {
        return newData();
    }

    /** 显示界面调用接口 */
    public static int show(string modelName, LayerBattleArrayData showData = null, Action<bool> showOver = null)
    {
        if (!LayerBattleArray.KEYS.uuidDict.contains(modelName))
        {
            Ctrl.errorLog("[LayerBattleArray] 不存在 子模块 " + modelName);
            return -1;
        }
        if(showData == null)
        {
            showData = newData();
        }
        int serialID = GameC.fgui.addView(new LayerBattleArrayLogic(modelName), showData, showOver);
        serialIDDict[serialID] = serialID;
        return serialID;
    }

    /** 显示界面调用接口 */
    public static int show(LayerBattleArrayData showData = null, Action<bool> showOver = null)
    {
        return show( LayerBattleArray.KEYS.none ,showData, showOver);
    }

    /** 带有加载完成的回调 */
    public static int show(Action<bool> showOver)
    {
        return show( LayerBattleArray.KEYS.none ,null, showOver);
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