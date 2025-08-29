/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using UnityEngine;
using ShineEngine;

public class BoardPrayHero : BaseModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://cte1pjmnpdli0" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new BoardPrayHero(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public BoardPrayHeroLogic logic => (BoardPrayHeroLogic) _logic;

    public Controller campController;
    public ItemEffectObj bgEffect;
    public GLabel titleComp;
    public FGUILoader campLoader;
    public FGUILoader qualityLoader;
    public GList tagList;
    public FGUILoader heroQuality;
    public ItemRoleAni roleAnim;
    public GImage newTip;
    public BoardPrayHero(string subName) : base(subName)
    {
    }

    public override void ConstructFromXML(FairyGUI.Utils.XML xml)
    {
        base.ConstructFromXML(xml);

        try
        {
            if (subName == KEYS.none)
            {
                campController = GetControllerAt(0);
                bgEffect = (ItemEffectObj)GetChildAt(0);
                titleComp = (GLabel)GetChildAt(1);
                campLoader = (FGUILoader)GetChildAt(2);
                qualityLoader = (FGUILoader)GetChildAt(3);
                tagList = (GList)GetChildAt(4);
                heroQuality = (FGUILoader)GetChildAt(6);
                roleAnim = (ItemRoleAni)GetChildAt(7);
                newTip = (GImage)GetChildAt(8);
            }
        }
        catch (Exception e)
        {
            Ctrl.errorLog("[解析FGUI错误] 尝试重新导出fgui到unity项目");
        }
    }
}

public partial class BoardPrayHeroData : IShowData
{
    // logic子节点
}

public partial class BoardPrayHeroLogic : BaseLogic
{

    /** 模块类型从定义 */
    public BoardPrayHero model => (BoardPrayHero) _model;
    /** 显示模块数据从定义 */
    public BoardPrayHeroData showData
    {
        get => (BoardPrayHeroData)_showData;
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

    public BoardPrayHeroLogic(string subModelName = "none", string name = "BoardPrayHeroLogic"):base(name,subModelName)
    {
        bindChilds();
    }

    private void bindChilds()
    {
    }

    /** 绑定模块名字函数 */
    public override string getModelName()
    {
        return "BoardPrayHero";
    }

    /** 获取UUID */
    public override string getModelUUID()
    {
        return BoardPrayHero.KEYS.uuidDict[this.subModelName];
    }

    /** 获取类型 */
    public override int getViewType()
    {
        return 4;
    }

    /** 资源所在包FGUI资源包名 */
    public override string getPackageName()
    {
        return "BoardPrayHero";
    }

    /** 静态方法 - 构建默认数据 */
    public static BoardPrayHeroData newData()
    {
        BoardPrayHeroData showData = new BoardPrayHeroData();
        return showData;
    }

    /** 构建默认数据 */
    public override IShowData getData()
    {
        return newData();
    }

    /** 显示界面调用接口 */
    public static int show(string modelName, BoardPrayHeroData showData = null, Action<bool> showOver = null)
    {
        if (!BoardPrayHero.KEYS.uuidDict.contains(modelName))
        {
            Ctrl.errorLog("[BoardPrayHero] 不存在 子模块 " + modelName);
            return -1;
        }
        if(showData == null)
        {
            showData = newData();
        }
        int serialID = GameC.fgui.addView(new BoardPrayHeroLogic(modelName), showData, showOver);
        serialIDDict[serialID] = serialID;
        return serialID;
    }

    /** 显示界面调用接口 */
    public static int show(BoardPrayHeroData showData = null, Action<bool> showOver = null)
    {
        return show( BoardPrayHero.KEYS.none ,showData, showOver);
    }

    /** 带有加载完成的回调 */
    public static int show(Action<bool> showOver)
    {
        return show( BoardPrayHero.KEYS.none ,null, showOver);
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