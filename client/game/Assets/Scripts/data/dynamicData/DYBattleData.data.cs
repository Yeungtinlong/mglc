using ShineEngine;
using UnityEngine;


/// <summary>
/// 战斗状态
/// </summary>
public class EnumSysBattleState
{
    public const int none = 0;
    
    // 初始化
    public const int init = 1;
    
    // 开始战斗
    public const int beginBattle = 2;
    
    // 战斗中
    public const int inBattle = 3;
    
    // 暂停
    public const int pauseBattle = 4;
    
    // 三选一
    public const int selectCard = 5;
    
    // 建造炮台
    public const int newTurret = 6;
    
    // 战斗结束
    public const int endBattle = 7;
    
    public const int move = 8;
    public const int finish = 9;
    
    // 销毁战斗
    public const int destory = 10;
    
    // 查看战斗信息
    public const int viewBattleInfo = 11;

    // 选基座
    public const int selectPedestal = 12;
    
    // 显示怪物信息
    public const int showMonster = 13;
    
    // 显示新怪
    public const int showNewMonster = 14;
    
    // 起始站台查看
    public const int startStationView = 15;
    
    // 起始站台查看结束，移动相机
    public const int startStationViewCameraMove = 16;
    
    // 复活
    public const int relive = 17;
    
    // 主界面
    public const int main = 18;
    
    // 主界面隐藏
    public const int mainUIHide = 19;
    
    // 主界面火车移动
    public const int mainTrainMove = 20;
}


#if UNITY_EDITOR

public class EnumSysBattleStateStr
{
    public static SMap<int, string> desDict = new SMap<int, string>()
    {
        { EnumSysBattleState.init, "初始化冒险" },
        { EnumSysBattleState.beginBattle, "节点开始" },
        { EnumSysBattleState.inBattle, "战斗" },
        { EnumSysBattleState.pauseBattle, "暂停" },
        { EnumSysBattleState.endBattle, "节点完成" },
        { EnumSysBattleState.move, "移动" },
        { EnumSysBattleState.finish, "完成冒险" },
    };
}

#endif

/// <summary>
/// 路径点方向
/// </summary>
public enum PathPosDir {
    NONE = 0, // 无
    UP = 1, // 上
    DOWN = 2, // 下
    LEFT, // 左
    LEFT_UP, // 右上
    LEFT_DOWN, // 左下
    RIGHT, // 右
    RIGHT_UP, // 右上
    RIGHT_DOWN, // 右下
}

/// <summary>
/// 单位位置数据
/// </summary>
public class UnitPosData
{
    // 位置
    public Vector2 pos;
    
    // 方向
    public PathPosDir dir;
    
    // 是否惊吓
    public bool isRage;
    
    // 角度
    public float angle;
}

/// <summary>
/// 碰撞形状
/// </summary>
public enum ColliderShapeType
{
    RECT = 1, // 正方形
    CIRCLE = 2, // 圆形
}

/// <summary>
/// 方向
/// </summary>
public enum Dir
{
    LEFT = 1, // 左
    RIGHT = 2, // 右
}

/// <summary>
/// 伤害统计
/// </summary>
public class BattleDamageStatItem
{
    // npcId
    public int npcId;
    
    // 伤害值
    public float val;
}

/// <summary>
/// 战斗经验值数据
/// </summary>
public class BattleExpData
{
    // 等级
    public int level = 1;
    
    // 经验值
    public float exp;

    // 最大等级
    public int maxLevel;
    
    // 是否最大等级
    public bool isMaxLevel;
}

/// <summary>
/// 战斗炮台数据
/// </summary>
public class BattleTurretItemData
{
    // 类型
    public int type;
    
    // 选择次数
    public int selectCount;

    // 卡牌Id
    public SList<int> cardIdList;

    // 增加穿透
    public int ctAddCount;

    // 伤害加成
    public float damageAddVal;
    
    // 吞噬速度加成
    public float digestAddVal;

    // 定身
    public float dsVal;

    // 变身卡牌Id
    public int bsCardId;

    // 增加子弹数
    public int bulletNum;

    // 宝箱鬼--吞噬上限
    public int digestMax;

    // 射程
    public float rangeVal;
}

/// <summary>
/// 战斗基座数据
/// </summary>
public class BattlePedestalItemData
{
    // 基座Id
    public int id;

    // 炮台类型
    public int turretType;

    // 位置
    public Vector2 pos;

    // 炮台显示位置
    public Vector2 turretPos;
    
    // 卡牌显示的坐标
    public Vector2 cardPos;
    
    // 战斗单位唯一Id
    public int unitSerialId;

    // 是否翻转
    public bool isFlipX;

    // 笔仙(思密达修士)头
    public GameObject bxHeadObj;
}

/// <summary>
/// 战斗卡牌数据
/// </summary>
public class BattleCardData
{
    // 已选卡牌数
    public int cardCount;

    // 刷新次数
    public int refreshCount;

    // 全都要次数
    public int allCount;
    
    // 已建炮台数
    public int turrentCount;
    
    // 炮塔Id
    public SList<int> turretIdList = new ();

    // 炮塔
    public SMap<int, BattleTurretItemData> turretItemMap = new();

    // 可选择的卡牌Id
    public SList<int> canSelectCardIdList = new SList<int>();

    // 卡牌选择次数
    public SMap<int, int> cardSelectCountMap = new SMap<int, int>();
    
    // 选择卡牌Id(新建防御塔卡牌)
    public int selectCardId;
    // 选择卡牌Id列表
    public SList<int> selectCardIdList = new SList<int>();
    
    // 是否广告刷新
    public bool isAdRefresh;
    
    // 已选高级卡数量 
    public int selectHighCardCount = 0;

    // 是否刷新
    public bool isRefresh = false;

    // 是否重选能力
    public bool isReSelect = false;
    
    /// <summary>
    /// 销毁战斗
    /// </summary>
    public void destroyBattle()
    {
        turretIdList.clear();
        turretItemMap.clear();
        canSelectCardIdList.clear();
        cardSelectCountMap.clear();
    }
}