using ShineEngine;

/// <summary>
/// 头颅再生子弹：以 itemPos 为起点、目标单位坐标为终点的抛物线/弧形轨迹
/// </summary>
public class TurretBxTlzsEmitItemData : EmitItemData
{
    // 是否穿透子弹
    public bool isCt;
    
    public override void handleArriveTarget()
    {
        // 伤害
        createDamage();
        
        // 范围伤害 
        aoeDamage();
        
        // 设置为可销毁
        if (ctCount > 0)
        {
            ctCount -= 1;
            canDestroy = true;
            
            var targetList = sourceUnit.findTarget(new BattleFindTargetParam()
            {
                findTargetType = BattleFindTargetType.random,
                emiter = sourceUnit.skillObjList[0].emiter,
                isMaxRange = true,
            });
            
            if (targetList.Count == 0)
            {
                return;
            }

            var bulletPos = itemPos;
            if (targetUnit != null)
            {
                bulletPos = targetUnit.posVec;
            }
            TimeDriver.instance.setTimeOut(() =>
            {
                var tmpTargetUnit = targetList[0];
                BattleManager.instance.emiterItemManager.emitItemData(new BattleEmitItemDataCreateParam()
                {
                    firePos = firePos,
                    bulletPos = bulletPos,
                    unit = sourceUnit,
                    targetUnit = tmpTargetUnit,
                    bulletId = bulletId,
                    moveSpeed = speed,
                    damageType = damageType,
                    skillObj = skillObj,
                    atkRate = atkRate,
                    bulletEffectSerialId = bulletEffectSerialId,
                    isArcLeft = false,
                    emiterIndex = 0,
                    ctCount = ctCount,
                    isCt = true,
                });
            }, 1);
        }
        else
        {
            canDestroy = true;    
        }

        // 子弹命中特效
        var bulletConfig = GBattleBulletConfig.getG(bulletId);
        if (bulletConfig.effectid2 > 0)
        {
            DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
            {
                type = Battle2SceneType.bulletHitEffect,
                bulletId = bulletId,
                pos = itemPos,
            });
        }

        if (!isCt)
        {
            sourceUnit.bxUnitData.tlzsSkillCastOver();
        }
    }

    /// <summary>
    /// 范围伤害
    /// </summary>
    public void aoeDamage()
    {
        if (sourceUnit.bxUnitData.tlzsAoeEmiter != null)
        {
            sourceUnit.bxUnitData.tlzsAoeEmiter.pos = itemPos;
            sourceUnit.bxUnitData.tlzsAoeEmiter.resetData();
        }
    }
}