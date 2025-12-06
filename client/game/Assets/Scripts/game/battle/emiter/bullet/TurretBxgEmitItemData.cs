/// <summary>
/// 宝箱鬼子弹
/// </summary>
public class TurretBxgEmitItemData : EmitItemData
{
    // 是否去
    public bool isGo;
    
    public override void createBullet()
    {
        base.createBullet();
        isGo = true;
    }

    /// <summary>
    /// 子弹到达目标后
    /// </summary>
    public override void handleArriveTarget()
    {
        if (isGo)
        {
            var bulletConfig = GBattleBulletConfig.getG(bulletId);
            
            // 命中特效
            if (bulletConfig.effectid2 > 0)
            {
                DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
                {
                    type = Battle2SceneType.bulletHitEffect,
                    bulletId = bulletId,
                    pos = itemPos,
                });
            }

            targetUnit.monsterData.isEat = true;
            targetUnit.monsterData.emitItemData = this;
            sourceUnit.bxgUnitData.addEatItem(targetUnit);
            BattleManager.instance.damageManager.addEatUnit(sourceUnit, targetUnit);
            
            trackTargetUnit = sourceUnit;
            targetPos = sourceUnit.posVec;
            speed = GBattleBulletConfig.getG(bulletId).speed1;
            
            isGo = false;

            // 处理口水有毒技能
            handleKsydSkill();
            
            // 隐藏buff特效
            targetUnit.hideBuffEffect(targetUnit.monsterData.dizzinessEffectSerialId);
        }
        else
        {
            canDestroy = true;
            checkSkillCastOver();
        }
    }

    /// <summary>
    /// 检查技能是否施法完成
    /// </summary>
    public void checkSkillCastOver()
    {
        if (skillObj != null && BattleSkillCastOverType.isHxBulletArrive(skillObj.skillConfig.castOverType))
        {
            skillObj.castOver();
        }
    }

    /// <summary>
    /// 处理口水有毒
    /// </summary>
    public void handleKsydSkill()
    {
        if (sourceUnit.isTurretBxg && sourceUnit.bxgUnitData.ksydSkillObj != null)
        {
            var skillObjData = sourceUnit.bxgUnitData.getKsydSkillObjData();
            if (skillObjData == null)
            {
                BattleUnitUtils.turretBxgLearnCardSkill(sourceUnit,
                    sourceUnit.bxgUnitData.ksydSkillObj.skillConfig.id);
                skillObjData = new UnitSkillObjData()
                {
                    isValid = true,
                    skillObj = sourceUnit.bxgUnitData.ksydSkillObj,
                    effectSerialId = 0,
                };
                sourceUnit.bxgUnitData.ksydSkillObjList.add(skillObjData);
            }
            skillObjData.isValid = true;
            skillObjData.effectSerialId = BattleManager.instance.getAndIncrSerialId();
            var emiter = skillObjData.skillObj.emiter as DamageRangeEmiter;
            emiter.pos = itemPos;
            emiter.resetData();
            DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
            {
                type = Battle2SceneType.bulletHitEffect,
                bulletId = sourceUnit.bxgUnitData.ksydSkillObj.skillConfig.bullet,
                pos = targetUnit.posVec,
                bulletEffectSerialId = skillObjData.effectSerialId,
            });
        }
    }
    
    public override void destory()
    {
        if (targetUnit != null)
        {
            BattleManager.instance.damageManager.eatAtkOver(targetUnit);
        }
        
        base.destory();
    }
}