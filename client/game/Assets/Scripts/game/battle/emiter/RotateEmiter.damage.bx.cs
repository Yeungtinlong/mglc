public partial class RotateEmiter
{
    /// <summary>
    /// 处理笔仙伤害
    /// </summary>
    public void handleBxDamage(BaseUnit targetUnit)
    {
        if (unit.isTurretBx)
        {
            // 给怪物加灼烧buff
            var skillObj = unit.skillObjList[0];
            if (skillObj.skillConfig.id == SkillIdType.skill24201)
            {
                if (targetUnit.monsterData.bxDamageEmiter == null)
                {
                    var emiterConfig = GBattleEmiterConfig.getG(EmiterIdType.emiter2412);
                    var damageEmiter = BattleManager.instance.damageEmiterManager.getDamageEmiter();
                    damageEmiter.num = emiterConfig.num;
                    damageEmiter.curNum = emiterConfig.num;
                    damageEmiter.fireRate = emiterConfig.coolTime;
                    damageEmiter.unit = unit;
                    damageEmiter.targetUnit = targetUnit;
                    damageEmiter.atkRate = skillObj.skillConfig.physics1;
                    damageEmiter.emitOverCb = targetUnit.hideBxFireBuff;
                    targetUnit.monsterData.bxDamageEmiter = damageEmiter;
                }
                targetUnit.monsterData.bxDamageEmiter.resetData();
                if (targetUnit.monsterData.bxFireBuffEffectSerialId == 0)
                {
                    var effectSerialId = BattleManager.instance.getAndIncrSerialId();
                    targetUnit.monsterData.bxFireBuffEffectSerialId = effectSerialId;
                    targetUnit.showBuffEffect(EffectIdType.effectId1405002, effectSerialId);
                }
            }
        }
    }
}