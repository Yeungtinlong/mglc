using ShineEngine;
using UnityEngine;

public partial class BaseUnit : IPoolObject
{
    // 单位唯一标识
    public int unitSerialId;
    
    // 单位资源(比如血量)
    public UnitProperty unitProperty;

    // 单位动态数据
    public DynamicUnitData dynamicData = new DynamicUnitData();

    // 位置参数
    public PathPosParam posParam;

    // 位置
    public Vector2 posVec;

    // 目标位置参数
    public PathPosParam targetParam;
    
    // 单位大小 
    public ObjShapeData shapeData;

    // 是否已进入列车
    public bool isEntry;

    // 是否被惊吓过 0未被惊吓 1惊吓中 2惊吓结束
    public int rageState = 0;
    
    // 是否可销毁
    public bool canDestroy;

    // 列车进站前不可移动
    public bool isCanMove;

    // 怪物数据
    public MonsterUnitData monsterData;

    // 英雄数据
    public HeroUnitData heroData;

    public UnitDamageData damageData;

    // 恐怖机器人
    public TurretKbjqrUnitData kbjqrUnitData;
    
    // 宝箱鬼
    public TurretBxgUnitData bxgUnitData;
    
    // 鬼蛛巢穴
    public TurretGzcxUnitData gzcxUnitData;

    // 鬼脸
    public HeroGlUnitData glUnitData;
    
    // 笔仙(思密达修士)
    public TurretBxUnitData bxUnitData;
    
    // 发射位置
    public Vector2[] firePosArr;
    
    // 子弹发射位置
    public Vector2[] bulletPosArr;
    
    // 宝箱鬼金币位置
    public Vector2 turretBxgGoldPos;
    
    // 是否死亡
    public bool isDie
    {
        get => dynamicData.dead;
        set => dynamicData.dead = value;
    }

    // 血量
    public int hp => unitProperty.resourece.hp;
    public int maxHp => unitProperty.resourece.maxHp;

    // 属性包
    public AttributePackage pkg => unitProperty.pkg;

    // npc类型
    public int npcType => unitProperty.npcType;
    
    // 伤害npcId
    public int damageNpcId => unitProperty.damageNpcId;

    public bool isMonster => npcType == NPCType.monster;
    
    public bool isHero => npcType == NPCType.hero;
    
    public bool isTurret => npcType == NPCType.turret;
    
    public float exp => isMonster ? monsterData.exp : 0;

    public int soulNum => isMonster ? monsterData.soul : 0;
    
    // 单位Id
    public int unitId => isTurret && unitProperty.id >= 1000 ? unitProperty.id / 1000 : unitProperty.id;

    // 射程
    public float atkRange => dynamicData.atkRange;
    public float sqrAtkRange => dynamicData.sqrAtkRange;
    
    // 是否宝箱鬼
    public bool isTurretBxg => isTurret && unitId == TurretType.bxg;
    
    // 是否恐怖机器人
    public bool isTurretKbjqr => isTurret && unitId == TurretType.kbjqr;
    
    // 是否鬼新娘
    public bool isTurretGxn => isTurret && unitId == TurretType.gxn;

    // 是否鬼蛛巢穴
    public bool isTurretGzcx => isTurret && unitId == TurretType.gzcx;

    // 是否笔仙
    public bool isTurretBx => isTurret && unitId == TurretType.bx;
    
    // 是否鬼脸
    public bool isHeroGl => isHero && unitId == HeroType.gl;
    
    // 穿透加成
    public int cdAddCount => heroData == null ? 0 : heroData.ctAddCount;
    
    // 伤害加成
    public float damageAddVal => heroData == null ? 0 : heroData.damageAddVal + heroData.pedestalDamageVal;
    
    // 增加子弹数
    public int bulletNum => heroData == null ? 0 : heroData.bulletNum;
    
    /// <summary>
    /// 构造函数
    /// </summary>
    public BaseUnit()
    {
        unitSerialId = BattleManager.instance.getAndIncrSerialId();
    }
    
    /// <summary>
    /// update更新
    /// </summary> 
    public void onUpdate(float delay)
    {
        if (isDie)
        {
            return;
        }
        
        // 眩晕
        dizzinessUpdate(delay);
        
        // 更新角色位置
        updatePos(delay);
        
        // buff
        buffUpdate(delay);
        
        // 技能update
        skillUpdate(delay);

        if (isMonster)
        {
            monsterUpdate(delay);
        }
    }

    /// <summary>
    /// 更新角色位置
    /// </summary>
    public void updatePos(float delay)
    {
        if (targetParam == null)
        {
            return;
        }

        if (!isCanMove)
        {
            return;
        }

        // 复活时间
        if (DYBattleData.shareData().reliveTime > 0 && (monsterData == null || !monsterData.isEat))
        {
            return;
        }
        
        // 如果是怪物，是否在排队进入列车中
        if (monsterData != null)
        {
            if (monsterData.isEat)
            {
                updateEatPos();
                return;
            }
            
            if (monsterData.isWaitEnterTrain || monsterData.isAtkFrozen || monsterData.isBxgDs || isDizziness())
            {
                return;
            }
        }
        
        // 惊吓中不移动位置
        if (rageState == 1)
        {
            return;
        }
        
        var tmpVec = targetParam.pos - posVec;
        var tmpDir = tmpVec.normalized;

        // 是否到达目标位置
        var isArrive = false;
        
        // 移动速度
        float moveSpeed = unitProperty.moveSpeed;
        if (isMonster && monsterData != null && !monsterData.isArriveEntryPos)
        {
            moveSpeed = unitProperty.stationMoveSpeed;
        }
        
        var moveDistance = moveSpeed * delay;
        if (tmpVec.magnitude <= moveDistance)
        {
            moveDistance = tmpVec.magnitude;
            isArrive = true;
        }

        posVec += tmpDir * moveDistance;

        var isTmpRage = rageState == 0 && posParam.isEntryTrain;
        if (!DYBattleData.shareData().posMap.TryGetValue(unitSerialId, out var posData))
        {
            posData = new UnitPosData()
            {
                pos = posVec,
                dir = posParam.dir,
                isRage = isTmpRage,
            };
            DYBattleData.shareData().posMap[unitSerialId] = posData;
        }
        else
        {
            posData.pos = posVec;
            posData.dir = posParam.dir;
            posData.isRage = isTmpRage;
        }

        // 惊吓中
        if (isTmpRage)
        {
            rageState = 1;
        }
        
        // 到达目标位置, 寻找下一个目标位置
        if (isArrive)
        {
            if (targetParam.isEntryPos && monsterData != null)
            {
                monsterData.isArriveEntryPos = true;
                monsterData.isWaitEnterTrain = true;
                BattleManager.instance.monsterUnitManager.waitEnterTrain(monsterData.entryId, unitSerialId);
            }
            posParam = targetParam;
            posVec = targetParam.pos;
            if (!isEntry)
            {
                isEntry = posParam.isEntryTrain;
                if (isEntry)
                {
                    DYBattleData.shareData().monsterNum += 1;
                    DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
                    {
                        type = Battle2SceneType.refreshMonsterNum,
                    });

                    if (monsterData != null)
                    {
                        monsterData.isRageText = false;
                    }

                    if (!GPlayer.data.adventure.monsterIdList.Contains(unitId) &&
                        !DYBattleData.shareData().newMonsterIdList.contains(unitId))
                    {
                        GPlayer.data.adventure.monsterIdList.Add(unitId);
                        DYBattleData.shareData().newMonsterIdList.add(unitId);
                        DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
                        {
                            type = Battle2SceneType.refreshNewMonster,
                        });
                    }
                }
            }
            
            targetParam = BattleManager.instance.getNextPosParam(posParam);
        }
    }

    /// <summary>
    /// 更新怪物被吞噬时位置
    /// </summary>
    public void updateEatPos()
    {
        posVec = monsterData.emitItemData.itemPos;
        
        if (!DYBattleData.shareData().posMap.TryGetValue(unitSerialId, out var posData))
        {
            return;
        }
        posData.pos = posVec;
        posData.dir = posParam.dir;
    }
    
    /// <summary>
    /// 怪物是否可被选择攻击
    /// </summary>
    /// <returns></returns>
    public bool isMonsterCanSelect()
    {
        var flag = !isDie && !canDestroy && isEntry;
        if (flag && monsterData != null)
        {
            flag = !monsterData.isEat;
        }
        return flag;
    }
    
    /// <summary>
    /// 销毁战斗单位
    /// </summary>
    public void onDestory()
    {
        buffObjList.Clear();
        needRemoveBuffObjList.Clear();
        
        skillObjList.Clear();
    }

    public void clear()
    {
    }

    /// <summary>
    /// 重置数据
    /// </summary>
    public void resetData()
    {
        unitSerialId = 0;
        unitProperty = null;
        dynamicData = null;
        posParam = null;
        posVec = Vector2.zero;
        targetParam = null;
        shapeData = null;
        isEntry = false;
        rageState = 0;
        canDestroy = false;
        monsterData = null;
        heroData = null;
        
        // buff
        buffObjList.Clear();
        needRemoveBuffObjList.Clear();
        
        // 技能
        skillObjList.Clear();
    }
}