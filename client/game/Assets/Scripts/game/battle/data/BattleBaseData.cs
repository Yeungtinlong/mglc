using System.Collections.Generic;
using UnityEngine;

public class BattleBaseData
{
}

/// <summary>
/// 炮塔类型
/// </summary>
public class TurretType
{
    // 空
    public const int none = 0;
    
    // 机枪
    public const int Gun = 1;
}

/// <summary>
/// 炮台等级数据
/// </summary>
public class TurretItemLevelData
{
    // 炮台类型
    public int type;
    
    // 炮台等级
    public int level;
}

/// <summary>
/// 创建炮台参数
/// </summary>
public class CreateTurretParam
{
    // id
    public int id;
    
    // 炮台类型
    public int turretType;

    // 发射位置
    public Vector2[] firePosArr;
}

/// <summary>
/// 场景2战斗类型
/// </summary>
public class Scene2BattleType
{
    public const int none = 0;

    // 暂停战斗
    public const int pauseBattle = 1;
    
    // 继续战斗
    public const int continueBattle = 2;
    
    // 退出战斗
    public const int exitBattle = 3;
    
    // 开始战斗
    public const int startBattle = 5;

    // 改变状态机状态
    public const int helperState = 6;
    
    // 创建炮台
    public const int createTurret = 7;

    // 设置路径点
    public const int pathPos = 8;
}

/// <summary>
/// 场景2战斗参数
/// </summary>
public class Scene2BattleParam
{
    public int type;
    
    // 炮台
    public int turretId;
    public int turretType;
    
    // 开火点
    public Vector2[] firePosArr;
    
    // 单位
    public BaseUnit unit;

    // 路径
    public List<List<PathPos>> pathList;

    // 状态机状态
    public int helperState;
}

/// <summary>
/// 位置点
/// </summary>
public class PathPos
{
    // 位置点索引
    public int posIndex;

    // 下个位置索引
    public int nextIndex;

    // 位置
    public Vector2 pos;

    // 范围
    public Bounds bounds;
}

/// <summary>
/// 路径点参数
/// </summary>
public class PathPosParam
{
    // 第几条路径
    public int startIndex;
    
    // 位置点索引
    public int posIndex;

    // 下个位置索引
    public int nextIndex;
    
    // 具体位置
    public Vector2 pos;
}

/// <summary>
/// 战斗状态
/// </summary>
class BattleState
{
    // 
    public const int none = 0;
    
    // 战斗中
    public const int battleing = 1;
    
    // 暂停
    public const int pause = 2;
}