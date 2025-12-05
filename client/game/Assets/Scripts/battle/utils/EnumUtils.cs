
/// <summary>
/// 战斗中玩家状态类型
/// </summary>
public class EnumBattleUnitStateType
{
    public const int findTarget = 1;
    public const int moveToTarget = 2;
    public const int attackTarget = 3;
    public const int dead = 4;
}

/// <summary>
/// 战斗索敌行为类型
/// </summary>
public class EnumBattleSelectTargetType
{
    public const int defauletTarget = 0;//默认目标
    public const int reSelectTarget = 1;//重选目标
    public const int uniqueTarget = 2;//独有目标
}

/// <summary>
/// 战斗清空目标类型
/// </summary>
public class EnumBattleClearTargetType
{
    public const int none = 0;//无
    public const int clearDefaultTarget = 1;//清空默认目标
    public const int clearUniqueTarget = 2;//清空都有目标
}

/// <summary>
/// 战斗阵营类型
/// </summary>
public class EnumBattleCampType
{
    public const int hero = 1;//友方
    public const int monster = 2;//敌方
    public const int self = 3;//自身
    public const int heroNotSelf = 4;//除自身以外的友方
}

/// <summary>
/// 战斗单位类型
/// </summary>
public class EnumBattleUnitType
{
    public const int mainHero = 1;//主角
    public const int hero = 2;//英雄
    public const int summons = 3;//召唤物
}

/// <summary>
/// 战斗目标排序类型
/// </summary>
public class EnumBattleSelectTargetSortType
{
    public const int distanceNear = 1;//距离最近
    public const int distanceFar = 2;//距离最远
    public const int random = 3;//随机
    public const int attackHigh = 4;//攻击最高
    public const int hpHigh = 5;//生命最高
    public const int hpLow = 6;//生命最低
}

/// <summary>
/// 战斗中技能类型
/// </summary>
public class EnumBattleSkillType
{
    public const int idle = 0;
    
    // 普攻
    public const int pg = 1;
    
    // 被动
    public const int bd = 2;
    
    // 大招
    public const int dz = 3;
    
    // 宝箱鬼--吐
    public const int bxgTu = 4;
}