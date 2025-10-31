using ShineEngine;

public class SingleEmiter : BaseEmiter
{
    // 发射数量
    public int num;

    // 已发射数量
    public int curNum;
    
    public override void update(float delay)
    {
        if (curNum >= num)
        {
            return;
        }
        
        nextFireTime -= delay;
        if (nextFireTime <= 0)
        {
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

        if (targetUnitList == null || targetUnitList.Count == 0)
        {
            Ctrl.log("发射器未找到目标对象");
            return;
        }
        
        var targetUnit = targetUnitList[0];
        if (targetUnit == null)
        {
            Ctrl.log("发射器未找到目标对象");
            return;
        }

        BattleManager.instance.emiterItemManager.emitItemData(new BattleEmitItemDataCreateParam()
        {
            firePos = firePos,
            unit = unit,
            targetUnit = targetUnit,
            bulletId = bulletId,
            moveSpeed = moveSpeed,
            damageType = damageType,
            skillObj = skillObj,
            atkRate = atkRate,
        });
    }

    /// <summary>
    /// 重置数据
    /// </summary>
    public override void resetData()
    {
        nextFireTime = 0f;
        curNum = 0;
    }
}