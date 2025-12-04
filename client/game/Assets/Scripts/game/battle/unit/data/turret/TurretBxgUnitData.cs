using ShineEngine;
using UnityEngine;

public class TurretBxgUnitData
{
    // 
    public SList<TurretBxgEatItemData> eatItemList = new SList<TurretBxgEatItemData>();

    // 最大吞噬数量
    public int eatMaxNum;
    
    // 消化时间
    public float eatCd;

    // 恶鬼突袭技能
    public UnitSkillObj egtxSkillObj;
    // 恶鬼突袭释放时间
    public float egtxCastTime;
    // 恶鬼突袭无目标时间
    public float egtxNoTargetTime;

    // 恶鬼突袭命中后产生持续伤害
    public SList<DamageEmiter> egtxEmiterList;
    
    // 口水有毒技能
    public UnitSkillObj ksydSkillObj;
    
    // 所属单位
    public BaseUnit unit;

    // 消化加速
    public float digestAddSpeed;
    
    // 消化上限增加
    public int digestAddMax;
    
    // 口水有毒
    public SList<UnitSkillObjData> ksydSkillObjList = new SList<UnitSkillObjData>();
    
    /// <summary>
    /// 是否可吞噬
    /// </summary>
    /// <returns></returns>
    public bool isCanEat()
    {
        return eatItemList.size() < eatMaxNum + digestAddMax;
    }

    public int getEatMax()
    {
        return eatMaxNum + digestAddMax;
    }
    
    /// <summary>
    /// 添加吞噬单位
    /// </summary>
    /// <param name="unit"></param>
    public void addEatItem(BaseUnit unit)
    {
        eatItemList.add(new TurretBxgEatItemData()
        {
            unit = unit,
            eatOverTime = eatCd
        });
    }
    
    public void update(float delay)
    {
        // 吞噬
        eatItemUpdate(delay);

        // 恶鬼突袭
        egtxSkillUpdate(delay);
    }

    /// <summary>
    /// 恶鬼突袭技能
    /// </summary>
    /// <param name="delay"></param>
    public void egtxSkillUpdate(float delay) {
        if (egtxSkillObj == null)
        {
            return;
        }

        var timePass = delay;
        if (egtxSkillObj.cooldown > 0)
        {
            egtxSkillObj.cooldown -= timePass;    
        }

        if (egtxSkillObj.cooldown <= 0)
        {
            if (egtxNoTargetTime > 0)
            {
                egtxNoTargetTime -= delay;
            }

            if (egtxNoTargetTime > 0)
            {
                return;
            }

            var targetList = unit.findTarget(new BattleFindTargetParam()
            {
                findTargetType = egtxSkillObj.skillConfig.targeting,
                emiter = egtxSkillObj.emiter,
            });
            if (targetList.Count == 0)
            {
                egtxNoTargetTime = ConstantUtils.skillNoAtkTargetCheckTime;
                return;
            }
            egtxSkillObj.emiter.targetUnitList = targetList;
            egtxSkillObj.cooldown = egtxSkillObj.skillConfig.coolTime;
            egtxCastTime = Time.time;
            unit.skillCast(egtxSkillObj);
        }
    }
    
    /// <summary>
    /// 吞噬帧更新
    /// </summary>
    /// <param name="delay"></param>
    public void eatItemUpdate(float delay)
    {
        if (digestAddSpeed > 0)
        {
            delay *= (1 + digestAddSpeed);
        }
        
        var maxCount = getEatMax();
        var atkVal = (int)(unit.damageData.atkVal * unit.skillObjList[0].skillConfig.physics * (1 + unit.damageAddVal));
        for (int i = eatItemList.size() - 1; i >= 0; i--)
        {
            TurretBxgEatItemData item = eatItemList.get(i);
            item.eatOverTime -= delay;
            if (item.eatOverTime <= 0)
            { 
                item.eatOverTime = eatCd;
                item.unit.changeHp(-atkVal);
                if (item.unit.isDie)
                {
                    var beforeCount = eatItemList.Count;
                    eatItemList.remove(i);
                    var afterCount = eatItemList.Count;
                    BattleManager.instance.damageManager.eatOver(unit,item.unit);

                    if (beforeCount >= maxCount && afterCount < maxCount)
                    {
                        playIdleAni();
                    }
                }
            }
        }
    }
    
    /// <summary>
    /// 是否释放中
    /// </summary>
    /// <returns></returns>
    public bool isEgtxCasting()
    {
        if (egtxCastTime > 0 && egtxCastTime + ConstantUtils.skillCastCheckTime <= Time.time)
        {
            egtxCastTime = 0;
        }

        return egtxCastTime > 0;
    }

    /// <summary>
    /// 口水有毒技能结束
    /// </summary>
    public void ksydSkillOver(UnitSkillObj skillObj)
    {
        foreach (var tmpData in ksydSkillObjList)
        {
            if (tmpData.skillObj == skillObj)
            {
                tmpData.isValid = false;
                DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
                {
                    type = Battle2SceneType.destroyBulletEffect,
                    bulletEffectSerialId = tmpData.effectSerialId,
                });
                tmpData.effectSerialId = 0;
            }
        }
    }

    /// <summary>
    /// 口水有毒技能对象
    /// </summary>
    /// <returns></returns>
    public UnitSkillObjData getKsydSkillObjData()
    {
        foreach (var tmpData in ksydSkillObjList)
        {
            if (!tmpData.isValid)
            {
                return tmpData;
            }
        }
        return null;
    }
    
    /// <summary>
    /// 播放休闲动画
    /// </summary>
    public void playIdleAni()
    {
         unit.playIdleAni();
    }
}