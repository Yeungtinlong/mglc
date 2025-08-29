/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using UnityEngine;
using ShineEngine;

public class BoardMonsterInfo : BaseModel
{

    public class KEYS
    {
        public const string none = "none";
        public static SMap < string, string > uuidDict = new SMap<string, string>(1)
        {
            { "none", "ui://egk9g74apymf0" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new BoardMonsterInfo(KEYS.none));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public BoardMonsterInfoLogic logic => (BoardMonsterInfoLogic) _logic;

    public ItemBoardComp boardComp;
    public GList tagList;
    public ItemPower powerComp;
    public ItemRoleAni roleAnim;
    public FGUITextField lvLb;
    public GList attrList;
    public GList skillList;
    public ItemHeroInfoSkillDetail skillDetailView;
    public BoardMonsterInfo(string subName) : base(subName)
    {
    }

    public override void ConstructFromXML(FairyGUI.Utils.XML xml)
    {
        base.ConstructFromXML(xml);

        try
        {
            if (subName == KEYS.none)
            {
                boardComp = (ItemBoardComp)GetChildAt(0);
                tagList = (GList)GetChildAt(1);
                powerComp = (ItemPower)GetChildAt(2);
                roleAnim = (ItemRoleAni)GetChildAt(3);
                lvLb = (FGUITextField)GetChildAt(4);
                attrList = (GList)GetChildAt(6);
                skillList = (GList)GetChildAt(7);
                skillDetailView = (ItemHeroInfoSkillDetail)GetChildAt(8);
            }
        }
        catch (Exception e)
        {
            Ctrl.errorLog("[解析FGUI错误] 尝试重新导出fgui到unity项目");
        }
    }
}

public partial class BoardMonsterInfoData : IShowData
{
    // logic子节点
}

public partial class BoardMonsterInfoLogic : BaseLogic
{

    /** 模块类型从定义 */
    public BoardMonsterInfo model => (BoardMonsterInfo) _model;
    /** 显示模块数据从定义 */
    public BoardMonsterInfoData showData
    {
        get => (BoardMonsterInfoData)_showData;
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

    public BoardMonsterInfoLogic(string subModelName = "none", string name = "BoardMonsterInfoLogic"):base(name,subModelName)
    {
        bindChilds();
    }

    private void bindChilds()
    {
    }

    /** 绑定模块名字函数 */
    public override string getModelName()
    {
        return "BoardMonsterInfo";
    }

    /** 获取UUID */
    public override string getModelUUID()
    {
        return BoardMonsterInfo.KEYS.uuidDict[this.subModelName];
    }

    /** 获取类型 */
    public override int getViewType()
    {
        return 4;
    }

    /** 资源所在包FGUI资源包名 */
    public override string getPackageName()
    {
        return "BoardMonsterInfo";
    }

    /** 静态方法 - 构建默认数据 */
    public static BoardMonsterInfoData newData()
    {
        BoardMonsterInfoData showData = new BoardMonsterInfoData();
        return showData;
    }

    /** 构建默认数据 */
    public override IShowData getData()
    {
        return newData();
    }

    /** 显示界面调用接口 */
    public static int show(string modelName, BoardMonsterInfoData showData = null, Action<bool> showOver = null)
    {
        if (!BoardMonsterInfo.KEYS.uuidDict.contains(modelName))
        {
            Ctrl.errorLog("[BoardMonsterInfo] 不存在 子模块 " + modelName);
            return -1;
        }
        if(showData == null)
        {
            showData = newData();
        }
        int serialID = GameC.fgui.addView(new BoardMonsterInfoLogic(modelName), showData, showOver);
        serialIDDict[serialID] = serialID;
        return serialID;
    }

    /** 显示界面调用接口 */
    public static int show(BoardMonsterInfoData showData = null, Action<bool> showOver = null)
    {
        return show( BoardMonsterInfo.KEYS.none ,showData, showOver);
    }

    /** 带有加载完成的回调 */
    public static int show(Action<bool> showOver)
    {
        return show( BoardMonsterInfo.KEYS.none ,null, showOver);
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