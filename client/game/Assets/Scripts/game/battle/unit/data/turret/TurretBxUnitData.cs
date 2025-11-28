/// <summary>
/// 笔仙
/// </summary>
public class TurretBxUnitData
{
    // 头颅再生技能
    public UnitSkillObj tlzsSkillObj;

    // 头颅再生有范围伤害
    public DamageRangeEmiter tlzsAoeEmiter;
    
    // 所属单位
    public BaseUnit unit;

    public void update(float delay)
    {
        // 头颅再生
        tlzsSkillUpdate(delay);

        if (tlzsAoeEmiter != null)
        {
            tlzsAoeEmiter.update(delay);
        }
    }

    /// <summary>
    /// 头颅再生技能
    /// </summary>
    /// <param name="delay"></param>
    public void tlzsSkillUpdate(float delay) {
        if (tlzsSkillObj == null)
        {
            return;
        }

        var timePass = delay;
        if (tlzsSkillObj.cooldown > 0)
        {
            tlzsSkillObj.cooldown -= timePass;    
        }

        if (tlzsSkillObj.cooldown <= 0)
        {
            var targetList = unit.findTarget(new BattleFindTargetParam()
            {
                findTargetType = tlzsSkillObj.skillConfig.targeting,
                emiter = tlzsSkillObj.emiter,
            });
            if (targetList.Count == 0)
            {
                return;
            }
            tlzsSkillObj.emiter.targetUnitList = targetList;
            tlzsSkillObj.cooldown = tlzsSkillObj.skillConfig.coolTime;
            unit.skillCast(tlzsSkillObj);
            unit.bxHeadHide();
        }
    }

    /// <summary>
    /// 头颅再生技能施法完成
    /// </summary>
    public void tlzsSkillCastOver()
    {
        var rotateEmiter = unit.skillObjList[0].emiter as RotateEmiter;
        if (rotateEmiter == null)
        {
            return;
        }

        if (rotateEmiter.isRotating())
        {
            DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
            {
                type = Battle2SceneType.bxHeadShow,
                serialId = unit.unitSerialId,
            });
        }
    }
}