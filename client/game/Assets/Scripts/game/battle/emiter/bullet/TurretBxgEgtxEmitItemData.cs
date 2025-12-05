using ShineEngine;

/// <summary>
/// 宝箱鬼--恶鬼突袭子弹
/// </summary>
public class TurretBxgEgtxEmitItemData : EmitItemData
{
    public override void handleDirectionArriveTarget(BaseUnit target)
    {
        base.handleDirectionArriveTarget(target);
        
        // 被冻结
        target.monsterData.isAtkFrozen = true;
        
        var emiter = sourceUnit.bxgUnitData.egtxEmiterList[bulletNum - 1];
        emiter.targetUnit = target;
        target.monsterData.bulletHitEffectSerialId = bulletHitEffectSerialId;
        emiter.emitOverCb = () =>
        {
            if (target.isMonsterCanSelect())
            {
                target.monsterData.isAtkFrozen = false;
            }

            if (bulletHitEffectSerialId > 0)
            {
                BattleUnitUtils.destoryBulletHitEffect(bulletHitEffectSerialId);
                bulletHitEffectSerialId = 0;
            }
        };
        emiter.resetData();
    }
}