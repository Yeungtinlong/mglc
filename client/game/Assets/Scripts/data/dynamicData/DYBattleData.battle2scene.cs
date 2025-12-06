using System;
using ShineEngine;
using UnityEngine;

/// <summary>
/// 战斗2场景
/// </summary>
public partial class DYBattleData
{
    // 战斗2场景类型
    public Action<Battle2SceneParam> battle2SceneAction;
}

/// <summary>
/// 战斗2场景类型
/// </summary>
public class Battle2SceneType
{
    public const int none = 0;

    // 创建怪物
    public const int createMonster = 1;
    // 怪物销毁
    public const int destoryMonster = 2;
    
    // 播放技能动画
    public const int playUnitSkillAni = 3;
    
    // 发车
    public const int trainMove = 4;
    
    // 停车
    public const int trainStop = 5;

    // 准备进站
    public const int trainPrepareEnterStation = 6;

    // 关窗
    public const int trainCloseWindow = 7;
    
    // 车轮动画
    public const int trainWheelAniStart = 8;
    
    // 开窗
    public const int trainOpenWindow = 9;
    
    // 刷新经验值
    public const int refreshExp = 10;
    
    // 刷新怪物
    public const int refreshMonsterNum = 11;
    
    // 刷新英雄技能
    public const int refreshHeroSkill = 12;
    
    // 切换战斗状态
    public const int alterHelperState = 13;
    
    // 刷新资源
    public const int refreshRes = 14;
    
    // 创建子弹
    public const int createBullet = 15;
    
    // 销毁子弹
    public const int destroyBullet = 16;

    // 被攻击
    public const int beAtk = 17;
    
    // 子弹发射特效
    public const int fireBulletEffect = 18;
    
    // 子弹命中特效
    public const int bulletHitEffect = 19;

    // 显示惊吓文本
    public const int showRageText = 20;
    
    // 销毁施法特效
    public const int destroyBulletEffect = 21;
    
    // 显示灵魂球
    public const int showSoulNum = 22;
    
    // 炮台变身
    public const int turretBs = 23;
    
    // 炮台变身2
    public const int turretBs2 = 24;
    
    // 刷新新怪物
    public const int refreshNewMonster = 25;
    
    // 防御塔播放idle动画
    public const int turretPlayIdleRedAni = 26;

    // 笔仙(思密达修士)头显示
    public const int bxHeadShow = 27;
    
    // 笔仙(思密达修士)头隐藏
    public const int bxHeadHide = 28;

    // 隐藏子弹对象
    public const int hideBullet = 29;

    // buff
    public const int showBuff = 30;
    public const int hideBuff = 31;
}

/// <summary>
/// 战斗2场景参数
/// </summary>
public class Battle2SceneParam
{
    // 类型
    public int type;

    // 单位Id
    public int unitId;

    // 单位唯一标识
    public int unitSerialId;
    
    // 唯一标识
    public int serialId;

    // 位置
    public Vector3 pos;

    // 血量
    public int maxHp;
    public int curHp;

    // 值
    public float val;
    
    // 是否死亡
    public bool isDie;

    // 技能类型
    public int skillType;

    // 子弹Id
    public int bulletId;

    // npc类型
    public int npcType;
    
    // 预生成怪物位置点Id
    public int preMonsterPosId;
    
    public int id;

    // 值
    public int intVal;
    
    // 战斗状态
    public int helperState;

    // 角度
    public float angle;

    // 是否在站台上
    public bool isStation = true;

    // 子弹施法特效Id
    public int bulletEffectSerialId;

    // 子弹命中特效Id
    public int bulletHitEffectSerialId;
    
    // 灵魂球数
    public int soulNum;

    // 是否吞噬
    public bool isEat;

    // 是否最后一个站台
    public bool isLastPlatform;

    // 加载子弹完成
    public Action<GameObject> loadBulletOver;
    
    //是否闪避
    public bool isDodge = false;

    //是否格挡
    public bool isParry = false;

    // 是否暴击
    public bool isCrit = false;

    // 旋转子弹参数
    public SList<RotateBulletCreateParam> rotateBulletParamList;
}

/// <summary>
/// 旋转子弹参数
/// </summary>
public class RotateBulletCreateParam
{
    // 位置
    public Vector3 pos;
    
    // 角度
    public float angle;
}