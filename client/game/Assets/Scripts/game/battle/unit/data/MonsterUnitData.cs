using ShineEngine;

public class MonsterUnitData
{
    // 怪物灵魂球 
    public int soul;
    
    // 怪物经验值 
    public float exp;

    // 是否到达入口位置
    public bool isArriveEntryPos;
    
    // 是否等待进入列车
    public bool isWaitEnterTrain;

    // 等待进入列车时间(排队时间)
    public float waitEnterTrainTime;

    // 入口Id
    public int entryId;

    // 是否显示过惊吓气泡
    public bool isRageText;

    // 是否攻击冻结
    public bool isAtkFrozen;

    // 是否吞噬
    public bool isEat;

    // 子弹对象
    public EmitItemData emitItemData;

    // 是否boss
    public bool isBoss;

    // 怪物受击特效
    public int bulletHitEffectSerialId;

    // 是否被宝箱鬼定身
    public bool isBxgDs;

    // 眩晕时间
    public float dizzinessTime;
    public int dizzinessEffectSerialId;

    // 笔仙伤害发射器
    public DamageEmiter bxDamageEmiter;
    public int bxFireBuffEffectSerialId;
}