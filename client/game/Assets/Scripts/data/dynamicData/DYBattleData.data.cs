using ShineEngine;
using UnityEngine;


/// <summary>
/// 战斗状态
/// </summary>
public class EnumSysBattleState
{
    public const int none = 0;
    public const int init = 1;
    public const int beginBattle = 2;
    public const int inBattle = 3;
    public const int pauseBattle = 4;
    public const int endBattle = 5;
    public const int move = 6;
    public const int finish = 7;
    public const int destory = 8;
}

/// <summary>
/// UI2战斗参数
/// </summary>
public class UI2BattleParam
{
    public int type;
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
    
    // buff数
    public int buffCount;
}