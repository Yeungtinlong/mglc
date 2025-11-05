/// <summary>
/// 回旋子弹(到达目标后, 停留, 然后返回)
/// </summary>
public class HxEmitItemData : EmitItemData
{
    // 是否停留
    public bool isStay;

    // 是否去
    public bool isGo;
    
    public override void createBullet()
    {
        base.createBullet();
        isStay = false;
        isGo = true;
    }

    public override void handleTarget(float delay)
    {
        if (!isStay)
        {
            base.handleTarget(delay);    
        }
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
            if (bulletConfig.effectid > 0)
            {
                DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
                {
                    type = Battle2SceneType.bulletHitEffect,
                    bulletId = bulletId,
                    pos = itemPos,
                });
            }

            // 命中后的行为
            if (bulletConfig.skillid > 0)
            {
                if (sourceUnit != null)
                {
                    sourceUnit.learnHeroBulletHitSkill(bulletConfig.skillid);
                    if (sourceUnit.heroData != null && sourceUnit.heroData.hitSkillObj != null &&
                    sourceUnit.heroData.hitSkillObj.emiter != null &&
                        sourceUnit.heroData.hitSkillObj.emiter is DamageRangeEmiter emiter)
                    {
                        emiter.emitOverCb = () =>
                        {
                            isStay = false;
                        };
                        emiter.pos = itemPos;
                    }
                }
            }

            if (targetUnit.monsterData != null)
            {
                targetUnit.monsterData.isAtkFrozen = true;
            }
            
            trackTargetUnit = sourceUnit;
            targetPos = sourceUnit.posVec;
            isUseTargetPos = true;
            speed = GBattleBulletConfig.getG(bulletId).speed1;
            
            isStay = true;
            isGo = false;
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
    
    public override void destory()
    {
        if (bulletEffectSerialId > 0)
        {
            DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
            {
                type = Battle2SceneType.destroyBulletEffect,
                bulletEffectSerialId = bulletEffectSerialId,
            });
        }

        if (targetUnit != null)
        {
            targetUnit.monsterData.isAtkFrozen = false;
        }
        
        base.destory();
    }
}