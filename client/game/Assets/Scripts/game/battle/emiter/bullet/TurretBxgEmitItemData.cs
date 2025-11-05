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
        if (targetUnit != null)
        {
            BattleManager.instance.damageManager.eatAtkOver(targetUnit);
        }
        
        base.destory();
    }
}