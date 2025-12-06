using System;
using System.Collections.Generic;
using ShineEngine;
using UnityEngine;

public class BattleBaseData
{
}

public class HeroType
{
    public const int none = 0;
    
    // 聂小倩
    public const int nxq = 1;
    
    // 鬼脸
    public const int gl = 2;
}

/// <summary>
/// 炮塔类型
/// </summary>
public class TurretType
{
    // 空
    public const int none = 0;
    
    // 宝箱鬼
    public const int bxg = 1;
        
    // 恐怖机器人
    public const int kbjqr = 2;
    public const int kbjqr_bs = 2000;
    
    // 鬼新娘
    public const int gxn = 3;
    
    // 鬼蛛巢穴
    public const int gzcx = 4;
    
    // 笔仙
    public const int bx = 5;
    
    // 机枪
    public const int TestGun = 1000;

    /// <summary>
    /// 是否恐怖机器人
    /// </summary>
    /// <param name="turretType"></param>
    /// <returns></returns>
    public static bool isKbjqr(int turretType)
    {
        return kbjqr == turretType || kbjqr_bs == turretType;
    }

    /// <summary>
    /// 是否鬼蛛巢穴
    /// </summary>
    /// <param name="turretType"></param>
    /// <returns></returns>
    public static bool isGzcx(int turretType)
    {
        return gzcx == turretType;
    }

    /// <summary>
    /// 是否宝箱鬼
    /// </summary>
    /// <param name="turretType"></param>
    /// <returns></returns>
    public static bool isBxg(int turretType)
    {
        if (turretType >= 1000)
        {
            turretType /= 1000;
        }
        return bxg == turretType;
    }
}

public class SkillIdType
{
    public const int skill21201 = 21201;
    public const int skill21301 = 21301;
    public const int skill20201 = 20201;
    public const int skill20301 = 20301;
    public const int skill22201 = 22201;
    public const int skill23201 = 23201;
    public const int skill23301 = 23301;
    public const int skill23402 = 23402;
    public const int skill24201 = 24201;
    public const int skill24301 = 24301;
}

public class BulletIdType
{
    // 宝箱鬼--恶鬼突袭子弹
    public const int bullet2003 = 2003;
    
    // 笔仙(思密达修士)普通子弹
    public const int bullet2401 = 2401;
    public const int bullet2402 = 2402;
    
    // 笔仙(思密达修士)子弹
    public const int bullet2403 = 2403;
}

public class EmiterIdType
{
    // 宝箱鬼--恶鬼突袭子弹命中后
    public const int emiter2004 = 2004;
    
    // 笔仙(思密达修士)普攻发射器
    public const int emiter2401 = 2401;
    
    // 笔仙(思密达修士)aoe伤害发射器
    public const int emiter2411 = 2411;
    
    public const int emiter2412 = 2412;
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
    
    // 子弹发射位置
    public Vector2[] bulletPosArr;
    
    // 炮台位置
    public Vector2 pos;

    // 卡牌Id
    public int cardId;

    // 创建完成回调
    public Action overCb;
    
    // 宝箱鬼金币位置
    public Vector2 turretBxgGoldPos;
}

/// <summary>
/// 创建英雄参数
/// </summary>
public class CreateHeroParam
{
    // id
    public int heroId;
    
    // 英雄位置
    public Vector2 pos;
    
    // 发射位置
    public Vector2[] firePosArr;
    
    // 子弹发射位置
    public Vector2[] bulletPosArr;
    
    // 普攻发射点
    public Vector2 pgFirePos;
}

/// <summary>
/// 学习技能参数
/// </summary>
public class SkillLearnParam
{
    // 技能Id
    public int skillId;
    
    // 战斗单位
    public BaseUnit unit;
    
    // 发射位置
    public Vector2[] firePosArr;
    
    // 子弹发射位置
    public Vector2[] bulletPosArr;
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
    
    // 创建英雄
    public const int createHero = 9;
    
    // 单位形状
    public const int setUnitShape = 10;
    
    // 子弹形状
    public const int setBulletShape = 11;
    
    // 英雄释放技能
    public const int heroCastSkill = 12;
    
    // 惊吓完成
    public const int rageOver = 13;
    
    // 火车完全停下
    public const int trainStopOver = 14;
    
    // 怪物生成点
    public const int monsterSpawnPos = 15;

    // 技能自动释放
    public const int skillAutoCast = 16;
    
    // 使用卡牌buff
    public const int selectCardUse = 17;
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

    // 子弹发射点
    public Vector2[] bulletPosArr;
    
    // 单位
    public BaseUnit unit;

    // 路径
    public List<List<PathPos>> pathList;

    // 状态机状态
    public int helperState;

    // 英雄Id
    public int heroId;

    // 位置
    public Vector2 pos;

    // 唯一标识
    public int serialId;

    // 形状
    public ObjShapeData shapeData;

    // npc类型
    public int npcType;

    // 怪物预生成点
    public SMap<int, SList<MonsterSpawnPos>> preMonsterSpawnMap;
    
    // 怪物生成点
    public SMap<int, SList<MonsterSpawnPos>> monsterSpawnMap;

    // 技能自动释放
    public bool isSkillAutoCast;
    
    // 是否可释放技能
    public bool isCanCastSkill;

    // 技能释放提示
    public string castSkillTips;

    // 卡牌Id
    public int cardId;

    // 宝箱鬼金币位置
    public Vector2 turretBxgGoldPos;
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
    
    // 朝向
    public PathPosDir dir;

    // 是否入口点
    public bool isEntryPos;
    
    // 是否已进入列车
    public bool isEntryTrain;
}

/// <summary>
/// 怪物生成位置数据
/// </summary>
public class MonsterSpawnPos
{
    // 位置
    public Vector2 pos;
    
    // 朝向
    public PathPosDir dir;

    // 是否预生成
    public bool isPreSpawn;

    // 预生成怪物位置点Id
    public int preMonsterPosId;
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
    
    // 朝向
    public PathPosDir dir;

    // 是否入口点
    public bool isEntryPos;
    
    // 是否已进入列车
    public bool isEntryTrain;

    // 预生成怪物位置点Id
    public int preMonsterPosId;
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

/// <summary>
/// 波次怪物数据
/// </summary>
public class MonsterWaveParam
{
    // 波次
    public int wave;
    
    // 已出怪物数
    public int monterNum;

    // 出怪频率
    public float monsterRate;
    
    // 下次出怪时间
    public float nextMonsterTime;

    // 灵魂球数
    public int baseSoulNum;
    // 灵魂球数组
    public int[] soulNumArr;
    
    // 该波次是否已结束
    public bool isOver;

    // 当前怪物数(预出怪逻辑使用)
    public int curMonsterNum;

    // 预生成怪是否完成
    public bool isPreSpawnOver;
}

/// <summary>
/// 怪物行走动画参数值
/// </summary>
public class MonsterWalkAniParamVal
{
    public const int none = 0;

    // 右 -> 下
    public const int right_down = 1;
    
    // 右 -> 上
    public const int right_up = 2;
    
    // 上 -> 左 
    public const int up_right = 3;
    
    // 下 -> 左 
    public const int down_right = 4;
    
    // 左 -> 下
    public const int left_down = 5;
    
    // 左 -> 上
    public const int left_up = 6;
    
    // 下 -> 左
    public const int down_left = 7;
    
    // 上 -> 左
    public const int up_left = 8;
    
    // 任意 -> 下
    public const int any_down = 1000;
    
    // 任意 -> 上
    public const int any_up = 1001;
    
    // 任意 -> 右
    public const int any_right = 1002;
    
    // 任意 -> 左
    public const int any_left = 1003;
}

/// <summary>
/// 发射器类型
/// </summary>
public class EnumEmiterType
{
    // 单发
    public const int single = 1;
    // 扇形发射
    public const int fan = 2;
    
    // 聂小倩大招
    public const int nxqdz = 3;

    // 伤害范围
    public const int damageRange = 4;
    
    // 旋转发射器
    public const int rotate = 5;
}

/// <summary>
/// 形状数据
/// </summary>
public class ObjShapeData
{
    // 默认数据
    private static ObjShapeData _defaultData = new ObjShapeData()
    {
        shapeType = ColliderShapeType.CIRCLE,
        radius = 0.2f
    };
    public static ObjShapeData defaultShapeData => _defaultData;
    
    // 形状
    public ColliderShapeType shapeType;
    // 圆形半径
    public float radius;
    // 长方形宽高
    public Vector2 size;

    /// <summary>
    /// 是否圆形
    /// </summary>
    /// <returns></returns>
    public bool isCircle()
    {
        return shapeType == ColliderShapeType.CIRCLE;
    }
    
    /// <summary>
    /// 是否长方形
    /// </summary>
    /// <returns></returns>
    public bool isRect()
    {
        return shapeType == ColliderShapeType.RECT;
    }
}

/// <summary>
/// 战斗伤害类型
/// </summary>
public class BattleDamageType
{
    public const int none = 0;
    
    // 普攻
    public const int pg = 1;
    
    // 被动
    public const int bd = 2;
    
    // 大招
    public const int dz = 3;

    /// <summary>
    /// 是否普攻
    /// </summary>
    /// <param name="type"></param>
    /// <returns></returns>
    public static bool isPg(int type)
    {
        return type == pg;
    }
}

/// <summary>
/// 怪物等待进入列车数据
/// </summary>
public class BattleMonsterWaitData
{
    // 上次进入时间
    public float lastTime;

    // 单位标识Id
    public SList<int> unitSerialIdList;

    // 是否第一个进入
    public bool isFirst;
}

/// <summary>
/// 火车状态
/// </summary>
public class BattleTrainState
{
    public const int none = 0;
    // 站台
    public const int station = 1;
    // 关窗
    public const int closeWindow = 2;
    // 行驶前(延迟行驶, UI效果用的)
    public const int beforeMove = 3;
    // 行驶中
    public const int move = 4;
    // 准备进站
    public const int prepareEnterStation = 5;
    // 进站
    public const int enterStation = 6;
    // 开窗
    public const int openWindow = 7;
    // 进站前(延迟进站, UI效果用的)
    public const int beforeStation = 8;
}

/// <summary>
/// 单个伤害
/// </summary>
public class DamageItemData
{
    // 攻击者
    public BaseUnit atkUnit;
    
    // 被攻击者
    public BaseUnit defUnit;

    // 伤害类型
    public int damageType;

    // 攻击时间
    public float atkTime;

    // 伤害比例
    public float atkRate = 1F;

    // 攻击回调
    public Action atkCb;
}

/// <summary>
/// 选取目标参数
/// </summary>
public class BattleFindTargetParam
{
    // 选取目标类型 1距离最近
    public int findTargetType;

    // 数量
    public int count;

    // 发射器
    public BaseEmiter emiter;

    // 最大射程
    public bool isMaxRange;
}

public class BattleFindTargetType
{
    // 距离最近
    public const int nearest = 1;
    
    // 随机
    public const int random = 2;
    
    // 距离最远
    public const int farthest = 3;
    
    // 随机方向
    public const int randomDir = 4;
    
    // 血量最高
    public const int hpHighest = 5;
    
    // 血量最低
    public const int hpLowest = 6;
    
    // 优先宠物单位, 随机选敌
    public const int petFirstRandom = 7;
}

/// <summary>
/// 创建子弹参数
/// </summary>
public class BattleEmitItemDataCreateParam
{
    // 发射位置
    public Vector2 firePos;

    // 子弹发射位置
    public Vector2 bulletPos;
    
    // 战斗单位
    public BaseUnit unit;

    // 目标单位
    public BaseUnit targetUnit;

    // 子弹Id
    public int bulletId;

    // 移动速度
    public float moveSpeed;

    // 伤害类型 1普攻 2被动 3大招
    public int damageType;

    // 技能对象
    public UnitSkillObj skillObj;
    
    // 伤害比例
    public float atkRate = 1F;
     
    // 飞行方向（用于扇形发射等）
    public Vector2 direction;
    
    // 施法特效Id
    public int bulletEffectSerialId;
    
    // 弧度是否向左
    public bool isArcLeft;

    // 发射器的索引
    public int emiterIndex;
    
    // 子弹飞行范围
    public float bulletFlyMaxRange;

    // 穿透次数
    public int ctCount;

    // 是否穿透子弹
    public bool isCt;

    // 第几发子弹
    public int bulletNum;
    
    // 子弹完成回调
    public Action overCb;
}

/// <summary>
/// 技能释放完成类型
/// </summary>
public class BattleSkillCastOverType
{
    public const int none = 0;
    
    // 子弹到达目标
    public const int bulletArrive = 1;
    
    // 子弹到达目标（回旋子弹回到角色身上）
    public const int hxBulletArrive = 2;
    
    // 发射完成
    public const int emitOver = 3;

    /// <summary>
    /// 发射完成
    /// </summary>
    /// <param name="type"></param>
    /// <returns></returns>
    public static bool isEmitOver(int type)
    {
        return type == emitOver;
    }

    /// <summary>
    /// 子弹到达目标
    /// </summary>
    /// <param name="type"></param>
    /// <returns></returns>
    public static bool isBulletArrive(int type)
    {
        return type == bulletArrive;
    }
    
    /// <summary>
    /// 子弹到达目标（回旋子弹回到角色身上）
    /// </summary>
    /// <param name="type"></param>
    /// <returns></returns>
    public static bool isHxBulletArrive(int type)
    {
        return type == hxBulletArrive;
    }
}

/// <summary>
/// 宝箱鬼吞噬数据
/// </summary>
public class TurretBxgEatItemData
{
    // 吞噬完成时间
    public float eatOverTime;

    // 被吞噬的单位
    public BaseUnit unit;
}

/// <summary>
/// 卡牌使用参数
/// </summary>
public class CardUseParam
{
    // 卡牌Id
    public int cardId;

    // 变身
    public bool isUseBs1 = true;

    // 变身
    public bool isUseBs2 = true;

    // 单位
    public BaseUnit unit;
}

public class BattleEffectData
{
    // 特效Id
    public int serialId;

    // 特效到期时间
    public float expireTime;
    
    // 特效持续时间
    public const float effectMaxTime = 10F;
}

/// <summary>
/// 技能对象数据
/// </summary>
public class UnitSkillObjData
{
    public UnitSkillObj skillObj;

    public bool isValid;

    public int effectSerialId;
}

/// <summary>
/// 怪物定身类型
/// </summary>
public class MonsterDsType
{
    public const int none = 0;

    // 宝箱鬼--恶鬼突袭
    public const int egtxDs = 1;
}