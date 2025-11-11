using System;
using ShineEngine;

public partial class SingleEmiter : BaseEmiter
{
    // 发射数量
    public int num;

    // 已发射数量
    public int curNum;

    // 已完成子弹(子弹达到目标)
    public int overNum;
    
    public override void update(float delay)
    {
        if (curNum >= num)
        {
            return;
        }
        
        nextFireTime -= delay;
        if (nextFireTime <= 0)
        {
            if (curNum == 0)
            {
                // 子弹发射特效
                var bulletConfig = GBattleBulletConfig.getG(bulletId);
                if (bulletConfig.effectid > 0)
                {
                    bulletEffectSerialId = BattleManager.instance.getAndIncrSerialId();

                    Action cb = () =>
                    {
                        DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
                        {
                            type = Battle2SceneType.fireBulletEffect,
                            bulletId = bulletId,
                            pos = firePos,
                            bulletEffectSerialId = bulletEffectSerialId,
                        });
                    };
                    if (bulletConfig.casttime > 0) {
                        TimeDriver.instance.setTimeOut(cb, (int)(bulletConfig.casttime * 1000));
                    }
                    else
                    {
                        cb.Invoke();
                    }
                }
            }
            curNum += 1;
            nextFireTime = fireRate;
            emit();

            if (curNum >= num && skillObj != null && BattleSkillCastOverType.isEmitOver(skillObj.skillConfig.castOverType))
            {
                if (skillObj.skillConfig.castOverTime > 0)
                {
                    TimeDriver.instance.setTimeOut(skillObj.castOver, skillObj.skillConfig.castOverTime);    
                }
                else
                {
                    skillObj.castOver();
                }
            }
        }
    }
    
    public override void emit()
    {
        if (unit == null)
        {
            Ctrl.log("发射器未设置所属对象");
            return;
        }

        // 随机一个方向
        if (skillObj != null && skillObj.skillConfig.targeting == BattleFindTargetType.randomDir)
        {
            BattleManager.instance.emiterItemManager.emitItemData(new BattleEmitItemDataCreateParam()
            {
                firePos = firePos,
                bulletPos = bulletPos,
                unit = unit,
                targetUnit = null,
                bulletId = bulletId,
                moveSpeed = moveSpeed,
                damageType = damageType,
                skillObj = skillObj,
                atkRate = atkRate,
                bulletEffectSerialId = bulletEffectSerialId,
                direction = randomDir(),
                bulletNum = curNum,
                overCb = bulletOverCb,
            });
            return;
        }

        if (targetUnitList == null || targetUnitList.Count == 0)
        {
            Ctrl.log("发射器未找到目标对象");
            return;
        }

        BaseUnit targetUnit;
        var targetCount = targetUnitList.Count;
        if (curNum > targetCount)
        {
            targetUnit = targetUnitList[MathUtils.randomRange2(0, targetCount - 1)];
        }
        else
        {
            targetUnit = targetUnitList[curNum - 1]; 
        }
        if (targetUnit == null)
        {
            Ctrl.log("发射器未找到目标对象");
            return;
        }

        BattleManager.instance.emiterItemManager.emitItemData(new BattleEmitItemDataCreateParam()
        {
            firePos = firePos,
            bulletPos = bulletPos,
            unit = unit,
            targetUnit = targetUnit,
            bulletId = bulletId,
            moveSpeed = moveSpeed,
            damageType = damageType,
            skillObj = skillObj,
            atkRate = atkRate,
            bulletEffectSerialId = bulletEffectSerialId,
            isArcLeft = curNum % 2 == 0,
            emiterIndex = emitIndex,
            bulletNum = curNum,
            overCb = bulletOverCb,
        });
    }

    /// <summary>
    /// 子弹完成回调
    /// </summary>
    public void bulletOverCb()
    {
        overNum += 1;

        if (overNum == num)
        {
            if (skillObj != null)
            {
                if (skillObj.isPg())
                {
                    // 炮台--鬼蛛巢穴
                    gzcxCastOverCb();    
                }
                else if (skillObj.isBd())
                {
                    // 炮台--鬼蛛巢穴
                    gzcxBdCastOverCb();
                }
            }
        }
    }

    /// <summary>
    /// 重置数据
    /// </summary>
    public override void resetData()
    {
        nextFireTime = 0f;
        curNum = 0;
        overNum = 0;
        if (skillObj != null)
        {
            if (skillObj.emiter != null)
            {
                num = GBattleEmiterConfig.getG(skillObj.emiter.id).num + unit.bulletNum;    
            }
        }
    }
}